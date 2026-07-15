# BUILD DEPLOY TEMPLATE LIBRARY

Collection of pipeline templates for Azure DevOps pipelines. These templates standardize CI/CD workflows for data science, machine learning, and data engineering projects on Databricks and GCP.

**Repository Link:** [build-deploy-template-library](https://dev.azure.com/digital-it-apps/Data-and-AI/_git/build-deploy-template-library)

---

## Table of Contents

1. [Quick Start](#quick-start)
2. [Prerequisites](#prerequisites)
3. [How to Use Templates](#how-to-use-templates)
4. [Available MLOps Templates](#available-mlops-templates)
   - [mlops_ado_lint.yaml](#mlops_ado_lintyaml)
   - [mlops_ado_pytest.yaml](#mlops_ado_pytestyaml)
   - [mlops_airflow_deploy.yaml](#mlops_airflow_deployyaml)
   - [mlops_airflow_testing.yaml](#mlops_airflow_testingyaml) (Deprecated)
   - [mlops_airflow_dag_handler.yaml](#mlops_airflow_dag_handleryaml)
   - [mlops_deploy_artifact_hatch.yaml](#mlops_deploy_artifact_hatchyaml)
   - [mlops_asset_bundle.yaml](#mlops_asset_bundleyaml)
   - [mlops_databricks_apps_deploy.yaml](#mlops_databricks_apps_deployyaml)
   - [mlops_databricks_genie_deploy.yaml](#mlops_databricks_genie_deployyaml)
5. [Complete Pipeline Examples](#complete-pipeline-examples)
6. [Pipeline Outputs and Dependencies](#pipeline-outputs-and-dependencies)
7. [Troubleshooting](#troubleshooting)
8. [Best Practices](#best-practices)

---

## Quick Start

Add this to your `azure-pipelines.yml`:

```yaml
resources:
  repositories:
    - repository: build-deploy-template-library
      ref: refs/heads/main
      type: git
      name: build-deploy-template-library

stages:
- stage: ADO_Lint
  jobs:
  - template: config/mlops_ado_lint.yaml@build-deploy-template-library

- stage: ADO_Pytest
  jobs:
  - template: config/mlops_ado_pytest.yaml@build-deploy-template-library
    parameters:
      CODE_PATH: "my_project"
      TEST_PATH: "tests"
      REQUIREMENTS_DEV_TXT_PATH: "requirements-dev.txt"
```

---

## Prerequisites

### Required Variables

Your pipeline must define these variables, place this snippet at the top of the pipeline file.

```yaml
variables:
  - name: Agent.Source.Git.ShallowFetchDepth
    value: 2
  - name: createdby
    value: "yourteam@nrg.com"
  - name: managedby
    value: "cloudformation"
  - name: activity
    value: "data-engineering"  # or "data-science", "mlops", etc.
  - name: project
    value: ${{ variables['Build.Repository.Name'] }} # It fetches the repo name from ADO
  - group: DATALAKE_GCP_ENV  # Contains GCP_PROJECT_ID_DEV, GCP_PROJECT_ID_STAGE, GCP_PROJECT_ID_PROD
  - group: SHIFT_LEFT_SECURITY_SCAN_CONFIG_VG  # Contains ORCA_SECURITY_API_TOKEN
```

These variable groups: `DATALAKE_GCP_ENV` and `SHIFT_LEFT_SECURITY_SCAN_CONFIG_VG` to your pipeline for GCP deployment and security scanning:

### Pipeline Triggers

```yaml
trigger:
  batch: true
  branches:
    exclude:
      - main
  tags:
    include:
      - "dev"      # Triggers running pipeline in development environment
```

---

## How to Use Templates

### 1. Reference the Template Repository

Add this snippet after the triggers definition of your `azure-pipelines.yml`:

```yaml
resources:
  repositories:
    - repository: build-deploy-template-library
      ref: refs/heads/main
      type: git
      name: build-deploy-template-library
```

### 2. Use Templates in Stages

Reference templates using the `@build-deploy-template-library` syntax:

```yaml
stages:
- stage: StageName
  jobs:
  - template: config/template-name.yaml@build-deploy-template-library
    parameters:
      PARAM_NAME: "value"
```

## Pipeline Stages

ADO pipelines are defined in stages, steps that can run independently or conditionally after a previous stage.

### 3. Configure Stage Dependencies

Chain stages together with dependencies and conditions:

```yaml
- stage: SecondStage
  displayName: "Second Stage"
  dependsOn: FirstStage
  condition: >
    and(
      succeeded(),
      eq(dependencies.FirstStage.outputs['JobName.StepName.VARIABLE_NAME'], 'true')
    )
```

---

## Available MLOps Templates

### mlops_ado_lint.yaml

**Purpose:** Runs code quality checks using pylint via the `scan_repo` command from `nrg-ado` package. Posts results as PR comments.

**When to Use:**

- Code quality enforcement
- Security package check
- Pull request validation
- Identifying code quality issues early

**How It Works:**

1. Detects changed `.py`, `.yaml`, and `.toml` files
2. Installs `nrg-ado` and optional dev dependencies
3. Runs `scan_repo` to lint code
4. Posts results as PR comment (if triggered by PR)

**Example:**

```yaml
- stage: ADO_Lint
  displayName: "Code Quality Check"
  jobs:
  - template: config/mlops_ado_lint.yaml@build-deploy-template-library
```

**Output Variables:** None

---

### mlops_ado_pytest.yaml

**Purpose:** Runs pytest tests with coverage reporting in Azure DevOps agents.

**When to Use:**

- Unit testing Python code
- Generating coverage reports
- Validating code changes before deployment

**Parameters:**

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `CODE_PATH` | string | Yes | - | Path to source code directory (added to PYTHONPATH) |
| `TEST_PATH` | string | Yes | - | Path to test directory containing pytest tests |
| `REQUIREMENTS_DEV_TXT_PATH` | string | Yes | - | Path to requirements-dev.txt file |

**How It Works:**

1. Creates virtual environment and installs dependencies
2. Sets up GCP authentication
3. Runs pytest with coverage
4. Publishes test results and coverage reports to ADO
5. Sets output variable `PASSED_PYTESTS` (true/false)

**Example:**

```yaml
- stage: ADO_Pytest
  displayName: "Run Pytest Tests"
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
    )
  jobs:
  - template: config/mlops_ado_pytest.yaml@build-deploy-template-library
    parameters:
      CODE_PATH: "module_data_science"
      TEST_PATH: "tests"
      REQUIREMENTS_DEV_TXT_PATH: "requirements-dev.txt"
```

**Output Variables:**

| Variable | Job Name | Step Name | Values | Description |
|----------|----------|-----------|--------|-------------|
| `PASSED_PYTESTS` | `PytestJob` | `run_pytest` | `true`/`false` | Whether all tests passed |

---

### mlops_airflow_deploy.yaml

This pipeline uses an ADO macro to select what environment to deploy to:

| Trigger           | Target Environment |
| ----------------- | ------------------ |
|   PRs             | `GCP stage`        |
|   Tag `stage`     | `GCP stage`        |
|   Branch `main`   | `GCP production`   |
|   Branch `prod`   | `GCP production`   |
|   Tag `dev`       | `GPC development`  |
|   Other branches  | `GCP Development`  |

**Deployment Targets:**

| Trigger | Environment | GCP Project |
|---------|-------------|-------------|
| Push to feature branch | Development | `GCP_PROJECT_ID_DEV` |
| PR to main | Stage | `GCP_PROJECT_ID_STAGE` |
| Push to main/prod | Production | `GCP_PROJECT_ID_PROD` |

**Purpose:** Creates or updates Airflow DAGs and optionally creates Databricks workflows.

**When to Use:**

- Deploying Airflow DAGs to MWAA
- Creating Databricks workflows
- Orchestrating data pipelines

**Parameters:** None (uses environment variables)

**Key Environment Variables:**

- `databricks_workflow_create`: Set to "1" to create Databricks workflows
- `release_date`: Date in YYYY-MM-DD format
- `CLOUD_ENV`: Set to "GCP"
- `GCP_PROJECT_ID`: Target GCP project

**Example:**

```yaml
- stage: AirflowCreate
  displayName: "Deploy Airflow DAGs"
  dependsOn: ADO_Pytest
  condition: >
    and(
      or(
        eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
        eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
      ),
      eq(dependencies.ADO_Pytest.outputs['PytestJob.run_pytest.PASSED_PYTESTS'], 'true')
    )
  jobs:
  - template: config/mlops_airflow_deploy.yaml@build-deploy-template-library
```

---

### mlops_airflow_testing.yaml

> ⚠️ **DEPRECATED**: This template is deprecated. Use `mlops_airflow_dag_handler.yaml` for new projects. Kept for compatibility with legacy projects only.

**Purpose:** Runs Airflow DAG integration tests by triggering DAG runs in GCP Composer.

**When to Use:**

- Legacy projects only - **DO NOT USE FOR NEW PROJECTS**
- Use `mlops_airflow_dag_handler.yaml` for new implementations

**Parameters:****

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `UNITTESTS` | string | No | `YES` | Set to "NO" to skip event file validation |
| `AIRFLOW_DAG_NAMES` | object | Yes | - | List of DAGs with their watched code paths |

**AIRFLOW_DAG_NAMES Structure:**

```yaml
AIRFLOW_DAG_NAMES:
  - dag_name: "databricks-myproject-unittest-A"
    code_paths:
      - "src/module_a"
      - "utils"
  - dag_name: "databricks-myproject-unittest-B"
    code_paths:
      - "src/module_b"
```

**How It Works:**

1. Validates that all `job_sources` in scheduled production DAGs have a test defined in the pipeline (if `UNITTESTS=YES`)
2. Detects changed files in git
3. For each DAG, checks if any files in `code_paths` changed
4. Triggers DAG run in GCP Composer if changes detected
5. Posts PR comment with list of triggered DAGs

**Example:****

```yaml
- stage: AirflowTest
  displayName: "Run Airflow Integration Tests"
  dependsOn: AirflowCreate
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
    )
  jobs:
  - template: config/mlops_airflow_testing.yaml@build-deploy-template-library
    parameters:
      UNITTESTS: "YES"
      AIRFLOW_DAG_NAMES:
        - dag_name: databricks-${{ variables.project }}-de-unittesting
          code_paths:
            - utils
            - DE_14_Days
        - dag_name: databricks-${{ variables.project }}-gme-unittesting
          code_paths:
            - utils
            - GME_14_Days
```

**Output Variables:** None

**PR Comment Example:**

```text
Resolve this comment when DAGs:
databricks-myproject-de-unittesting
databricks-myproject-gme-unittesting
Are successful.
https://764730584505328.8.gcp.databricks.com/jobs?query=databricks-myproject
```

---

### mlops_airflow_dag_handler.yaml

**Purpose:** Modern replacement for `mlops_airflow_testing.yaml`. Handles Airflow DAG testing and management with improved functionality.

**When to Use:**

- Integration testing of Airflow DAGs
- Validating DAG changes before production
- Managing DAG lifecycle in CI/CD
- **USE THIS instead of deprecated `mlops_airflow_testing.yaml`**

**Parameters:**

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `LOG_LEVEL` | string | No | `INFO` | Logging level for the handler |
| `UNITTESTS` | string | No | `YES` | Set to "NO" to skip unit test validation |
| `AIRFLOW_DAG_NAMES` | object | Yes | - | List of DAGs with their watched code paths |

**AIRFLOW_DAG_NAMES Structure:**

```yaml
AIRFLOW_DAG_NAMES:
  - dag_name: "databricks-myproject-handler-A"
    code_path: "src/module_a"  # Note: singular 'code_path'
  - dag_name: "databricks-myproject-handler-B"
    code_path: "src/module_b"
```

**How It Works:**

1. Posts PR comments with DAG names that need testing
2. Handles DAG lifecycle management
3. Improved error handling and logging
4. Better integration with modern CI/CD practices

**Example:**

```yaml
- stage: AirflowDAGHandler
  displayName: "Handle Airflow DAGs"
  dependsOn: AirflowCreate
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
    )
  jobs:
  - template: config/mlops_airflow_dag_handler.yaml@build-deploy-template-library
    parameters:
      LOG_LEVEL: "INFO"
      UNITTESTS: "YES"
      AIRFLOW_DAG_NAMES:
        - dag_name: databricks-${{ variables.project }}-de-handler
          code_path: DE_14_Days
        - dag_name: databricks-${{ variables.project }}-gme-handler
          code_path: GME_14_Days
```

**Output Variables:** None

---

### mlops_deploy_artifact_hatch.yaml

**Purpose:** Builds and publishes Python packages to Azure DevOps artifact feed using Hatch.

**When to Use:**

- Publishing Python packages
- Creating distributable wheels
- Sharing code across projects

**Parameters:**

| Parameter | Type | Required | Default | Description |
|-----------|------|----------|---------|-------------|
| `PACKAGE_NAME` | string | Yes | - | Name of the package (for version checking) |

**Requirements:**

- `pyproject.toml` with package configuration
- Package version must be incremented from last published version

**Example:**

```yaml
- stage: ADO_Artifact
  displayName: "Publish Python Package"
  dependsOn: ADO_Pytest
  condition: >
    and(
      or(
        eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
        eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
      ),
      eq(dependencies.ADO_Pytest.outputs['PytestJob.run_pytest.PASSED_PYTESTS'], 'true')
    )
  jobs:
  - template: config/mlops_deploy_artifact_hatch.yaml@build-deploy-template-library
    parameters:
      PACKAGE_NAME: "module-data-science"
```

**Output Variables:** None

**Package Requirements:**

Your `pyproject.toml` must include:

```toml
[project]
name = "module-data-science"
version = "1.2.3"
description = "Data science utilities"

[build-system]
requires = ["hatchling"]
build-backend = "hatchling.build"
```

---

### mlops_asset_bundle.yaml

**Purpose:** Deploys Databricks Asset Bundles using Databricks CLI.

**When to Use:**

- Deploying Databricks jobs
- Managing Databricks workflows
- Infrastructure as code for Databricks

**Parameters:** None (uses `databricks.yml` configuration)

**Requirements:**

- `databricks.yml` in project root
- Bundle configuration for dev/stage/prod targets

**Example:**

```yaml
- stage: DatabricksBundle
  displayName: "Deploy Databricks Bundle"
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
    )
  jobs:
  - template: config/mlops_asset_bundle.yaml@build-deploy-template-library
```

**Bundle Configuration Example:**

```yaml
# databricks.yml
bundle:
  name: my-project

targets:
  dev:
    mode: development
    workspace:
      host: https://dev.databricks.com

  stage:
    mode: staging
    workspace:
      host: https://stage.databricks.com

  prod:
    mode: production
    workspace:
      host: https://prod.databricks.com

resources:
  jobs:
    my_job:
      name: my-job-${bundle.target}
      tasks:
        - task_key: main_task
          notebook_task:
            notebook_path: /Workspace/notebooks/main.py
```

---

### mlops_databricks_apps_deploy.yaml

**Purpose:** Deploys Databricks Apps from the `apps/` folder.

**When to Use:**

- Deploying Dash or Streamlit applications to Databricks
- Creating interactive data applications
- Building ML model serving interfaces

**Parameters:** None

**Requirements:**

- Apps defined in `apps/` folder
- App configuration files

**Example:**

```yaml
- stage: DatabricksApps
  displayName: "Deploy Databricks Apps"
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
    )
  jobs:
  - template: config/mlops_databricks_apps_deploy.yaml@build-deploy-template-library
```
---

### mlops_databricks_genie_deploy.yaml

**Purpose:** Deploys Databricks Genie Spaces from the `genie_config/` folder.

**When to Use:**

- Deploying Databricks Genie Space to Databricks
- Creating Natural language interface to data in Unity Catalog

**Parameters:** None

**Requirements:**

- Genie space config files defined in `genie_config/` folder

**Example:**

```yaml
- stage: DatabricksAGenieDeploy
  displayName: "Deploy Databricks Genie Spaces"
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'], 'refs/heads/main')
    )
  jobs:
  - template: config/mlops_databricks_genie_deploy.yaml@build-deploy-template-library
```
---

## Pipeline Outputs and Dependencies

### Output Variables

Templates generate output variables that subsequent stages can reference:

| Template | Job Name | Step Name | Variable | Values | Description |
|----------|----------|-----------|----------|--------|-------------|
| `mlops_ado_pytest.yaml` | `PytestJob` | `run_pytest` | `PASSED_PYTESTS` | `true`/`false` | Whether all tests passed |

### Stage Dependencies

Templates are designed to work together in sequence:

```yaml
# Typical dependency chain
ADO_Lint → ADO_Pytest → (AirflowCreate | ADO_Artifact) → AirflowDAGHandler
```

**Dependency Patterns:**

1. **Lint First**: Always run `mlops_ado_lint.yaml` before other stages
2. **Test Gate**: Use `PASSED_PYTESTS` output to gate deployments
3. **Parallel Deployment**: Airflow and Artifact stages can run in parallel after tests
4. **Integration Testing**: Run `mlops_airflow_dag_handler.yaml` after deployments

**Example Dependency Configuration:**

```yaml
- stage: ADO_Pytest
  dependsOn: ADO_Lint
  
- stage: AirflowCreate
  dependsOn: ADO_Pytest
  condition: eq(dependencies.ADO_Pytest.outputs['PytestJob.run_pytest.PASSED_PYTESTS'], 'true')
```

---

## Complete Pipeline Examples

Templates developed and maintained by the MLOps team to deploy assets via Azure Pipelines. Their name contains the prefix `mlops_*`.

```yaml
variables:
  - name: Agent.Source.Git.ShallowFetchDepth
    value: 2
  - name: createdby
    value: "itadmin@nrg.com"
  - name: managedby
    value: "cloudformation"
  - name: project
    value: "module-data-science"
  - name: activity
    value: "data-engineering"
  - group: DATALAKE_GCP_ENV
  - group: SHIFT_LEFT_SECURITY_SCAN_CONFIG_VG

pool:
  name: 'Azure Pipelines'
  vmImage: 'ubuntu-latest'

trigger:
  batch: true # https://docs.microsoft.com/en-us/azure/devops/pipelines/repos/azure-repos-git?view=azure-devops&tabs=yaml#ci-triggers
  branches:
    exclude:
      - main
  # also trigger pipeline when the "dev" tag is created
  tags:
    include:
      - "dev"

resources:
  repositories:
    - repository: build-deploy-template-library
      ref: refs/heads/main
      type: git
      name: build-deploy-template-library

stages:
- stage: ADO_Lint
  jobs:
  - template: config/mlops_ado_lint.yaml@build-deploy-template-library

- stage: ADO_Pytest  # on dev tag or PR to main only
  displayName: "Run Pytest in ADO pipeline."
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'],'refs/heads/main')
    )
  jobs:
  - template: config/mlops_ado_pytest.yaml@build-deploy-template-library
    parameters:
        PATH_REQUIREMENTS_DEV_TXT: "module_data_science/requirements-dev.txt"

- stage: AirflowCreate
  displayName: "Airflow DAG Create or Update"
  dependsOn: ADO_Pytest
  condition: >
    and(
      or(
        eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
        eq(variables['System.PullRequest.TargetBranch'],'refs/heads/main')
      ),
      eq(dependencies.ADO_Pytest.outputs['PytestJob.run_pytest.PASSED_PYTESTS'], 'true')
    )
  jobs:
  - template: config/mlops_airflow_deploy.yaml@build-deploy-template-library

- stage: ADO_Artifact
  displayName: 'ADO Deploy Package'
  dependsOn: AirflowCreate
  condition: >
    and(
      or(
        eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
        eq(variables['System.PullRequest.TargetBranch'],'refs/heads/main')
      ),
      eq(dependencies.ADO_Pytest.outputs['PytestJob.run_pytest.PASSED_PYTESTS'], 'true')
    )
  jobs:
  - template: config/mlops_deploy_artifact_hatch.yaml@build-deploy-template-library

- stage: AirflowDAGHandler
  displayName: "Airflow DAG Handler"
  dependsOn: ADO_Artifact
  condition: >
    or(
      eq(variables['Build.SourceBranch'], 'refs/tags/dev'),
      eq(variables['System.PullRequest.TargetBranch'],'refs/heads/main')
    )
  jobs:
  - template: config/mlops_airflow_dag_handler.yaml@build-deploy-template-library
    parameters:
      AIRFLOW_DAG_NAMES:
      - dag_name: databricks-${{ variables.project }}-integration-unittesting
        code_paths:
          - module_data_science

```

---

## Troubleshooting

### Common Issues

#### Authentication Errors

**Problem**: `Authentication failed` or `Access denied` errors

**Solutions:**

- Verify variable groups are linked to your pipeline
- Check service connections have proper permissions
- Ensure `System.AccessToken` has required scope

#### Package Installation Failures

**Problem**: `pip install` fails with dependency conflicts

**Solution**: Review requirements files and package conflicts.

#### Test Coverage Issues

**Problem**: `Coverage XML was not created, skipping upload`

**Solutions:**

- Install `pytest-cov`: Add to `requirements-dev.txt`
- Use correct flags: `pytest --cov=. --cov-report=xml`
- Check file permissions in build directory

#### GCP Authentication Issues

**Problem**: `Unable to authenticate with GCP`

**Solutions:**

- Verify `DATALAKE_GCP_ENV` variable group exists
- Check GCP service account permissions
- Ensure project IDs are correctly set

### Error Reference

| Error Pattern | Likely Cause | Solution |
|---------------|--------------|----------|
| `scan_repo command not found` | `nrg-ado` not installed | Check package installation in lint stage |
| `No module named 'pytest'` | Missing test dependencies | Add `pytest` to `requirements-dev.txt` |
| `Bundle validation failed` | Invalid `databricks.yml` | Validate bundle configuration syntax |
| `DAG not found` | Airflow deployment failed | Check DAG deployment logs |

---

## Best Practices

### Template Selection

**Choose the Right Templates**:

- Use `mlops_ado_lint.yaml` for all pipelines
- Add `mlops_ado_pytest.yaml` for Python projects with tests
- Include `mlops_airflow_deploy.yaml` for orchestration workflows
- Use `mlops_airflow_dag_handler.yaml` for DAG testing (replaces deprecated `mlops_airflow_testing.yaml`)
- Use `mlops_asset_bundle.yaml` for Databricks job deployments

### Pipeline Organization

**Stage Ordering**:

```yaml
# Recommended stage sequence
stages:
1. ADO_Lint          # Always first
2. ADO_Pytest        # Before any deployments
3. Parallel:
   - AirflowCreate   # Orchestration
   - ADO_Artifact    # Package publishing
4. AirflowDAGHandler # Integration testing
```

**Conditional Logic**:

- Gate deployments on successful tests
- Use environment-specific conditions
- Implement proper error handling

### Security Guidelines

**Variable Management**:

- Store secrets in Azure Key Vault
- Use variable groups for environment configuration
- Never hardcode sensitive information

**Access Control**:

- Limit pipeline permissions to required scopes
- Use service connections for external authentication
- Regularly audit access permissions

### Performance Optimization

**Pipeline Efficiency**:

- Use parallel stages when possible
- Cache dependencies between runs
- Minimize checkout operations
- Use specific triggers to avoid unnecessary runs

**Resource Management**:

- Choose appropriate agent pools
- Monitor pipeline duration and costs
- Clean up temporary resources

### Testing Strategies

**Comprehensive Coverage**:

- Unit tests with `mlops_ado_pytest.yaml`
- Integration tests with `mlops_airflow_dag_handler.yaml`
- Security scanning with lint templates
