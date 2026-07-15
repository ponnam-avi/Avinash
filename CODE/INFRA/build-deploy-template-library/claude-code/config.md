# Build and Deployment Configuration

This document describes the organization and structure of Azure DevOps (ADO) pipeline configuration files for CI/CD workflows.

## Overview

The organization uses a template-based approach for CI/CD pipelines where:
- **Project repositories** contain minimal `config/build.yaml` and `config/deployment.yaml` files
- **Template library** (`build-deploy-template-library/config/`) provides reusable stage and job templates
- Projects reference templates using `@TemplateRepository` syntax for consistency and maintainability

## File Organization

### Project Repository Structure

Each project repository contains two main configuration files:

```
project-repo/
├── config/
│   ├── build.yaml          # CI pipeline (dev/PR builds)
│   ├── deployment.yaml     # CD pipeline (main branch deployments)
│   ├── runbooks.yaml       # Optional: Runbook deployment mapping
│   ├── logging_config.yaml # Optional: Logger configuration
│   └── <project>.yaml      # Optional: Project-specific configurations
```

### Template Library Structure

The template library contains reusable pipeline components:

```
build-deploy-template-library/
└── config/
    ├── build.yaml                           # Template for build pipelines
    ├── deployment.yaml                      # Template for deployment pipelines
    ├── mlops_ado_lint.yaml                 # Code linting stage
    ├── mlops_ado_pytest.yaml               # Unit testing stage
    ├── mlops_ado_pytest_publish_report.yaml # Testing with report publishing
    ├── mlops_airflow_deploy.yaml           # Airflow DAG deployment
    ├── mlops_airflow_dag_handler.yaml      # Airflow DAG testing (dev)
    ├── mlops_airflow_testing.yaml          # Airflow DAG testing (prod)
    ├── mlops_runbook_deploy.yaml           # Runbook deployment to wiki
    ├── mlops_databricks_apps_deploy.yaml   # Databricks apps deployment
    ├── mlops_databricks_genie_deploy.yaml  # Databricks Genie deployment
    ├── mlops_asset_bundle.yaml             # Databricks asset bundle deployment
    ├── mlops_deploy_artifact_twine.yaml    # Python package deployment (twine)
    ├── mlops_deploy_artifact_hatch.yaml    # Python package deployment (hatch)
    └── include-*.yaml                       # Include templates for various platforms
```

## build.yaml - CI Pipeline

The `build.yaml` file defines the continuous integration pipeline that runs on:
- Pull requests to main
- Commits to non-main branches
- Dev tag creation

### Standard Structure

```yaml
# ADO pipeline for build
variables:
  - name: Agent.Source.Git.ShallowFetchDepth
    value: 2
  - name: createdby
    value: "datascience@nrg.com"
  - name: managedby
    value: "cloudformation"
  - name: project
    value: variables['Build.Repository.Name']
  - name: activity
    value: "data-science"
  - group: DATALAKE_GCP_ENV  # Variable group for environment config

pool:
  name: "Azure Pipelines"
  vmImage: "ubuntu-latest"

trigger:
  batch: true
  branches:
    exclude:
      - main
  tags:
    include:
      - 'dev'

resources:
  repositories:
    - repository: TemplateRepository
      ref: refs/heads/main
      type: git
      name: build-deploy-template-library

stages:
  - stage: ADO_Lint
    jobs:
      - template: config/mlops_ado_lint.yaml@TemplateRepository
        parameters:
          REQUIREMENTS_DEV_TXT_PATH: requirements_build.txt

  - stage: ADO_Pytest
    dependsOn: ADO_Lint
    jobs:
      - template: config/mlops_ado_pytest.yaml@TemplateRepository
        parameters:
          CODE_PATH:  # Root directory (optional)
          TEST_PATH: tests_revee
          REQUIREMENTS_DEV_TXT_PATH: requirements_build.txt

  - stage: AirflowCreate
    displayName: "Airflow DAG Create or Update"
    dependsOn: ADO_Pytest
    condition: >
      or(
        eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
        eq(variables['System.PullRequest.TargetBranch'],'refs/heads/main')
      )
    jobs:
      - template: config/mlops_airflow_deploy.yaml@TemplateRepository

  - stage: AirflowTest
    displayName: "Airflow run DAGs"
    dependsOn: AirflowCreate
    jobs:
      - template: config/mlops_airflow_dag_handler.yaml@TemplateRepository
        parameters:
          UNITTESTS: NO
          AIRFLOW_DAG_NAMES:
            - dag_name: databricks-my-project-pipeline
              code_paths:
                - notebooks/my_notebook.py
                - module_folder/

  - stage: 'DeployPackageDev'
    dependsOn: ADO_Pytest
    condition: ne(variables['Build.SourceBranch'], 'refs/tags/dev')
    jobs:
      - job: "CheckChanges"
        displayName: "Check Python code changes"
        steps:
          - bash: |
              # Check if package version is alpha/beta
              curver=`python package/setup.py --version`
              if echo "$curver" | grep -qE 'a|b'; then
                echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]true"
              else
                echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]false"
              fi
            name: check_changes
      - template: deploy-package.yaml
```

### Key Components

**Variables Section:**
- Standard metadata tags (`createdby`, `managedby`, `project`, `activity`)
- Variable groups for environment-specific configuration
- Agent configuration for shallow git fetch

**Trigger Configuration:**
- `batch: true` - Batch multiple commits into single pipeline run
- `branches.exclude: [main]` - Don't trigger on main branch commits
- `tags.include: ['dev']` - Trigger on dev tag creation

**Resources:**
- References the `build-deploy-template-library` repository for accessing templates

**Standard Stages:**
1. **ADO_Lint**: Code quality checks (pylint, black, isort)
2. **ADO_Pytest**: Unit test execution
3. **AirflowCreate**: Deploy Airflow DAGs to dev environment
4. **AirflowTest**: Test deployed DAGs with sample data
5. **DeployPackageDev** (optional): Deploy Python packages to artifact registry

## deployment.yaml - CD Pipeline

The `deployment.yaml` file defines the continuous deployment pipeline that runs on:
- Commits to the main branch
- Production releases

### Standard Structure

```yaml
# ADO pipeline for deployment
variables:
  - name: Agent.Source.Git.ShallowFetchDepth
    value: 2
  - name: createdby
    value: "datascience@nrg.com"
  - name: managedby
    value: "cloudformation"
  - name: project
    value: variables['Build.Repository.Name']
  - name: activity
    value: "data-science"
  - group: DATALAKE_GCP_ENV

pool:
  name: "Azure Pipelines"
  vmImage: "ubuntu-latest"

trigger:
  batch: true
  branches:
    include:
      - main

resources:
  repositories:
    - repository: TemplateRepository
      ref: refs/heads/main
      type: git
      name: build-deploy-template-library

stages:
  - stage: "Deployment"
    displayName: "Deploy Package nrg_pricing"
    jobs:
      - job: "CheckChanges"
        displayName: "Check Python code changes"
        steps:
          - bash: |
              # Check if Python code changed in last commit
              MATCH_COUNT=$(git diff HEAD HEAD~ --name-only | grep -E '^package/' | wc -l)
              if [[ $MATCH_COUNT -gt 0 ]]; then
                echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]true"
              else
                echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]false"
              fi
            name: check_changes
      - template: deploy-package.yaml

  - stage: AirflowCreateProd
    displayName: "Airflow DAG Create or Update Prod"
    jobs:
      - template: config/mlops_airflow_deploy.yaml@TemplateRepository
        parameters:
          UNITTESTS: NO

  - stage: AirflowOnce
    displayName: "Airflow run DAGs"
    dependsOn: AirflowCreateProd
    jobs:
      - template: config/mlops_airflow_testing.yaml@TemplateRepository
        parameters:
          UNITTESTS: NO
          AIRFLOW_DAG_NAMES:
            - dag_name: databricks-my-project-pipeline
              code_paths:
                - notebooks/my_notebook.py

  - stage: "DeployRunbook"
    displayName: "Deploy Runbook"
    jobs:
      - template: config/mlops_runbook_deploy.yaml@TemplateRepository
```

### Key Components

**Trigger Configuration:**
- `branches.include: [main]` - Only trigger on main branch commits
- `batch: true` - Batch multiple commits into single pipeline run

**Standard Stages:**
1. **Deployment**: Deploy Python packages to production artifact registry
2. **AirflowCreateProd**: Deploy Airflow DAGs to production
3. **AirflowOnce**: Validate deployed DAGs with smoke tests
4. **DeployRunbook**: Deploy documentation to wiki

## logging_config.yaml - Logger Configuration

The `logging_config.yaml` file defines logging levels for different modules in your project. This allows fine-grained control over log verbosity for different components.

### Structure

```yaml
loggers:
  module.name.component:
    level: LOG_LEVEL

root:
  level: LOG_LEVEL
```

### Log Levels

Standard Python logging levels (in order of increasing severity):
- **DEBUG**: Detailed diagnostic information (most verbose)
- **INFO**: Confirmation that things are working as expected
- **WARNING**: Something unexpected happened, but the application is still working
- **ERROR**: A serious problem has occurred, some functionality may not work
- **CRITICAL**: A very serious error that may prevent the program from continuing

### Example Configuration

```yaml
loggers:
  # Suppress verbose PySpark connection logs
  pyspark.sql.connect.client.core:
    level: ERROR
  py4j.protocol.Py4JNetworkError:
    level: ERROR

  # Project-specific modules - INFO level for monitoring
  pricing.nrg_pricing.pricing_period:
    level: INFO
  pricing.nrg_pricing.nb_utils:
    level: INFO
  pricing.nrg_pricing.utils:
    level: INFO
  revee.revee_utils:
    level: INFO

  # Shared library modules
  module_spark.nrg_qlib:
    level: INFO
  module_spark.databricks_util:
    level: INFO
  module_nonspark.common_util:
    level: INFO

# Root logger catches all unconfigured loggers
root:
  level: ERROR
```

### Usage in Code

The logging configuration is typically loaded during notebook initialization:

```python
from module_spark.databricks_util import initialize_notebook

# Initialize with logging configuration
logger = initialize_notebook("..")
logger.setLevel("INFO")

# Logging configuration from config/logging_config.yaml is automatically applied
logger.info("Starting processing")
logger.debug("Debug information")  # Only shown if level is DEBUG
logger.warning("Warning message")
logger.error("Error occurred")
```

### Configuration Patterns

#### Development Configuration

For development, use more verbose logging:

```yaml
loggers:
  your_project.module:
    level: DEBUG  # Show all debug messages

root:
  level: INFO  # Show info and above for all other modules
```

#### Production Configuration

For production, reduce verbosity:

```yaml
loggers:
  your_project.critical_module:
    level: INFO  # Monitor critical components

  your_project.other_module:
    level: WARNING  # Only warnings and errors

  # Suppress noisy third-party libraries
  pyspark:
    level: ERROR
  py4j:
    level: ERROR

root:
  level: ERROR  # Only errors for unconfigured modules
```

#### Troubleshooting Configuration

When debugging issues, temporarily increase verbosity:

```yaml
loggers:
  your_project.problematic_module:
    level: DEBUG  # Detailed diagnostics

  pyspark.sql:
    level: WARNING  # See PySpark warnings

root:
  level: WARNING
```

### Best Practices

1. **Suppress noisy libraries**: Set verbose third-party libraries to ERROR or WARNING
   ```yaml
   loggers:
     pyspark.sql.connect.client.core:
       level: ERROR
   ```

2. **Monitor critical paths**: Set business logic modules to INFO for visibility
   ```yaml
   loggers:
     your_project.billing.calculator:
       level: INFO
   ```

3. **Use hierarchical names**: Logger names follow Python module hierarchy
   ```yaml
   # All loggers under 'your_project.utils' will inherit if not specified
   loggers:
     your_project.utils:
       level: WARNING
   ```

4. **Root logger as fallback**: Set root logger to ERROR to catch unexpected verbose output
   ```yaml
   root:
     level: ERROR
   ```

5. **Document important loggers**: Add comments explaining why specific levels are set
   ```yaml
   loggers:
     # Set to ERROR - generates too much noise during normal operation
     pyspark.sql.connect.client.core:
       level: ERROR

     # Set to INFO - critical for monitoring pipeline health
     your_project.pipeline:
       level: INFO
   ```

### Common Logger Modules

**PySpark and Databricks:**
- `pyspark.sql.connect.client.core` - Spark SQL connection logs
- `py4j.protocol.Py4JNetworkError` - Py4J network errors
- `pyspark.sql.execution` - SQL execution logs
- `databricks.connect` - Databricks Connect logs

**Project Modules:**
- `<project>.<module>` - Your project modules
- `module_spark.*` - Shared Spark utilities
- `module_nonspark.*` - Shared non-Spark utilities

### Dynamic Log Level Changes

For temporary debugging without modifying config files:

```python
import logging

# Get specific logger
logger = logging.getLogger('your_project.module')

# Temporarily increase verbosity
original_level = logger.level
logger.setLevel(logging.DEBUG)

# ... debug code ...

# Restore original level
logger.setLevel(original_level)
```

### Environment-Specific Configuration

For different environments, use conditional configuration:

```yaml
# config/logging_config_dev.yaml
loggers:
  your_project:
    level: DEBUG
root:
  level: INFO

# config/logging_config_prod.yaml
loggers:
  your_project:
    level: INFO
root:
  level: ERROR
```

Load the appropriate config based on environment:

```python
import os
from module_spark.databricks_util import initialize_notebook

env = os.getenv('ENVIRONMENT', 'dev')
logger = initialize_notebook("..", config_file=f"config/logging_config_{env}.yaml")
```

## Template Reference

### mlops_ado_lint.yaml

Runs code quality checks using pylint, black, and isort.

**Parameters:**
- `REQUIREMENTS_DEV_TXT_PATH` (string): Path to requirements file for linting dependencies

**Usage:**
```yaml
- template: config/mlops_ado_lint.yaml@TemplateRepository
  parameters:
    REQUIREMENTS_DEV_TXT_PATH: requirements_build.txt
```

### mlops_ado_pytest.yaml

Executes unit tests using pytest.

**Parameters:**
- `CODE_PATH` (string): Root directory for code (optional, defaults to repo root)
- `TEST_PATH` (string): Directory containing tests (e.g., `tests/`, `tests_revee/`)
- `REQUIREMENTS_DEV_TXT_PATH` (string): Path to requirements file for test dependencies

**Usage:**
```yaml
- template: config/mlops_ado_pytest.yaml@TemplateRepository
  parameters:
    CODE_PATH:
    TEST_PATH: tests_revee
    REQUIREMENTS_DEV_TXT_PATH: requirements_build.txt
```

### mlops_airflow_deploy.yaml

Deploys Airflow DAGs to Composer environment.

**Parameters:**
- `UNITTESTS` (string): "YES" or "NO" - whether this is a unittest deployment

**Usage:**
```yaml
- template: config/mlops_airflow_deploy.yaml@TemplateRepository
  parameters:
    UNITTESTS: NO
```

### mlops_airflow_dag_handler.yaml

Tests Airflow DAGs in dev environment.

**Parameters:**
- `UNITTESTS` (string): "YES" or "NO"
- `AIRFLOW_DAG_NAMES` (list): List of DAG configurations to test

**DAG Configuration:**
- `dag_name` (string): Airflow DAG name
- `code_paths` (list): List of file paths or directories affected by this DAG

**Usage:**
```yaml
- template: config/mlops_airflow_dag_handler.yaml@TemplateRepository
  parameters:
    UNITTESTS: NO
    AIRFLOW_DAG_NAMES:
      - dag_name: databricks-product-revee-pipeline
        code_paths:
          - revee/
          - pricing/
          - notebooks/migrate_tables_nb.py
      - dag_name: databricks-product-revee-attributes
        code_paths:
          - job_dataeng/pricing_tariftyp_attributes_nb.py
```

### mlops_airflow_testing.yaml

Tests Airflow DAGs in production environment (smoke tests).

**Parameters:**
- `UNITTESTS` (string): "YES" or "NO"
- `AIRFLOW_DAG_NAMES` (list): List of DAG configurations to test

**Usage:**
```yaml
- template: config/mlops_airflow_testing.yaml@TemplateRepository
  parameters:
    UNITTESTS: NO
    AIRFLOW_DAG_NAMES:
      - dag_name: databricks-product-revee-migrate-tables
        code_paths:
          - notebooks/migrate_tables_nb.py
```

### mlops_runbook_deploy.yaml

Deploys runbooks to Azure DevOps wiki based on `config/runbooks.yaml` mapping.

**No parameters required.** Reads `config/runbooks.yaml` from the project repository.

**Usage:**
```yaml
- template: config/mlops_runbook_deploy.yaml@TemplateRepository
```

## Common Patterns

### Standard Data Science Project

Minimal configuration for standard data science projects:

**build.yaml:**
```yaml
variables:
  - name: activity
    value: "data-science"
  - group: DATALAKE_GCP_ENV

trigger:
  batch: true
  branches:
    exclude:
      - main

resources:
  repositories:
    - repository: TemplateRepository
      type: git
      name: build-deploy-template-library

stages:
  - stage: ADO_Lint
    jobs:
      - template: config/mlops_ado_lint.yaml@TemplateRepository

  - stage: ADO_Pytest
    dependsOn: ADO_Lint
    jobs:
      - template: config/mlops_ado_pytest.yaml@TemplateRepository
        parameters:
          TEST_PATH: tests

  - stage: AirflowCreate
    dependsOn: ADO_Pytest
    jobs:
      - template: config/mlops_airflow_deploy.yaml@TemplateRepository

  - stage: AirflowTest
    dependsOn: AirflowCreate
    jobs:
      - template: config/mlops_airflow_dag_handler.yaml@TemplateRepository
        parameters:
          AIRFLOW_DAG_NAMES:
            - dag_name: databricks-my-project-pipeline
              code_paths:
                - notebooks/
```

**deployment.yaml:**
```yaml
variables:
  - name: activity
    value: "data-science"
  - group: DATALAKE_GCP_ENV

trigger:
  branches:
    include:
      - main

resources:
  repositories:
    - repository: TemplateRepository
      type: git
      name: build-deploy-template-library

stages:
  - stage: AirflowCreateProd
    jobs:
      - template: config/mlops_airflow_deploy.yaml@TemplateRepository

  - stage: DeployRunbook
    jobs:
      - template: config/mlops_runbook_deploy.yaml@TemplateRepository
```

### Project with Python Package

For projects that publish Python packages to artifact registry:

**Additional stage in build.yaml:**
```yaml
stages:
  # ... lint, pytest, airflow stages ...

  - stage: 'DeployPackageDev'
    dependsOn: ADO_Pytest
    jobs:
      - job: "CheckChanges"
        steps:
          - bash: |
              curver=`python package/setup.py --version`
              if echo "$curver" | grep -qE 'a|b'; then
                echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]true"
              fi
            name: check_changes
      - template: deploy-package.yaml
```

**Additional stage in deployment.yaml:**
```yaml
stages:
  - stage: "Deployment"
    jobs:
      - job: "CheckChanges"
        steps:
          - bash: |
              MATCH_COUNT=$(git diff HEAD HEAD~ --name-only | grep -E '^package/' | wc -l)
              if [[ $MATCH_COUNT -gt 0 ]]; then
                echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]true"
              fi
            name: check_changes
      - template: deploy-package.yaml

  # ... airflow and runbook stages ...
```

### Databricks Asset Bundles

For projects using Databricks Asset Bundles (DABs):

**Additional stage:**
```yaml
stages:
  # ... other stages ...

  - stage: DatabricksAssetBundle
    displayName: "Deploy Databricks Asset Bundle"
    jobs:
      - template: config/mlops_asset_bundle.yaml@TemplateRepository
        parameters:
          ENVIRONMENT: dev  # or prod
```

## Variable Groups

Common variable groups used across pipelines:

### DATALAKE_GCP_ENV

Contains environment-specific configuration for GCP data lake:
- Databricks workspace URLs
- Service account credentials
- GCS bucket names
- Composer (Airflow) environment details

**Usage:**
```yaml
variables:
  - group: DATALAKE_GCP_ENV
```

## Conditional Execution

### Stage Conditions

**Run only on specific branches:**
```yaml
- stage: AirflowCreate
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'],'refs/heads/main')
    )
```

**Run only when not on dev tag:**
```yaml
- stage: DeployPackageDev
  condition: ne(variables['Build.SourceBranch'], 'refs/tags/dev')
```

### Dynamic Variable Setting

**Set variables based on checks:**
```bash
# In bash script
if [[ $CONDITION ]]; then
  echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]true"
else
  echo "##vso[task.setvariable variable=BUILD_VALIDATION;isOutput=true]false"
fi
```

**Use in subsequent jobs:**
```yaml
condition: eq(dependencies.CheckChanges.outputs['check_changes.BUILD_VALIDATION'], 'true')
```

## Best Practices

### Template References

1. **Always use @TemplateRepository**: Reference templates from the library using `@TemplateRepository` suffix
   ```yaml
   - template: config/mlops_ado_lint.yaml@TemplateRepository
   ```

2. **Pin template version (optional)**: For stability, reference specific commit or tag
   ```yaml
   resources:
     repositories:
       - repository: TemplateRepository
         ref: refs/tags/v1.2.3  # Specific version
         type: git
         name: build-deploy-template-library
   ```

### Stage Dependencies

1. **Use dependsOn for sequential stages**:
   ```yaml
   - stage: ADO_Pytest
     dependsOn: ADO_Lint

   - stage: AirflowCreate
     dependsOn: ADO_Pytest
   ```

2. **Omit dependsOn for parallel stages**:
   ```yaml
   - stage: LintCode
   - stage: SecurityScan
   # Both run in parallel
   ```

### Airflow DAG Testing

1. **Specify code_paths accurately**: Include all files and directories that affect the DAG
   ```yaml
   - dag_name: databricks-my-project-pipeline
     code_paths:
       - module_name/        # Entire directory
       - notebooks/specific_notebook.py  # Specific file
       - config/pipeline.yaml  # Config file
   ```

2. **Test critical DAGs in build**: Include smoke tests for critical pipelines
   ```yaml
   AIRFLOW_DAG_NAMES:
     - dag_name: databricks-critical-pipeline
       code_paths:
         - critical_module/
   ```

### Package Deployment

1. **Check for changes before deploying**: Avoid unnecessary deployments
   ```bash
   MATCH_COUNT=$(git diff HEAD HEAD~ --name-only | grep -E '^package/' | wc -l)
   if [[ $MATCH_COUNT -gt 0 ]]; then
     # Deploy
   fi
   ```

2. **Use semantic versioning**: Follow semver for package versions
   - Alpha/beta versions for development: `1.0.0a1`, `1.0.0b2`
   - Release versions for production: `1.0.0`

## Troubleshooting

### Pipeline Not Triggering

**Issue**: Pipeline doesn't run on expected branches/tags

**Solutions**:
- Verify trigger configuration matches branch/tag name exactly
- Check that `batch: true` isn't delaying execution
- Ensure branch protection rules allow pipeline execution

### Template Not Found

**Issue**: Error loading template from TemplateRepository

**Solutions**:
- Verify `resources.repositories` configuration is correct
- Check template path uses correct `config/` prefix
- Ensure template exists in build-deploy-template-library

### Stage Skipped

**Issue**: Stage doesn't execute even though dependencies passed

**Solutions**:
- Check `condition` expression evaluates to true
- Verify `dependsOn` stages completed successfully
- Review variable values used in conditions

### Airflow DAG Test Failures

**Issue**: DAG tests fail in AirflowTest stage

**Solutions**:
- Verify `code_paths` includes all modified files
- Check DAG configuration in `events/` files
- Review Airflow logs for specific error messages
- Ensure test data exists for DAG execution

## Migration Guide

### From Legacy Pipelines

When migrating from legacy pipeline configurations:

1. **Extract common stages to templates**: Identify repeated patterns
2. **Create build.yaml and deployment.yaml**: Separate CI and CD concerns
3. **Reference template library**: Use `@TemplateRepository` for all templates
4. **Update variable groups**: Migrate to DATALAKE_GCP_ENV group
5. **Test in dev first**: Validate with dev tag before merging to main

### Template Updates

When template library updates are available:

1. **Review changelog**: Check template library release notes
2. **Test in feature branch**: Validate changes don't break pipeline
3. **Update incrementally**: Migrate one stage at a time
4. **Pin versions if needed**: Use specific template version for stability

## Reference

- **Template Library**: build-deploy-template-library repository
- **ADO Documentation**: [Azure Pipelines YAML schema](https://docs.microsoft.com/en-us/azure/devops/pipelines/yaml-schema)
- **Airflow Integration**: See [events.md](events.md) for DAG configuration details
- **Runbook Deployment**: See [datascience.md](datascience.md) for runbooks.yaml format
