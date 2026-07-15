# Data Science Project Standards

This file provides common guidance for data science projects in the organization. Include this file in your project's CLAUDE.md or use it as a reference for project-specific instructions.

## Project Structure

### Standard Directories

**`config/`** - Configuration and pipeline definitions
- Pipeline configuration YAML files (parameters, schedules, dependencies)
- Repo-specific configuration files (database connections, feature flags, etc.)
- `runbooks.yaml` - Defines runbook locations and their corresponding wiki target paths

**`events/`** - Airflow orchestration
- Airflow DAG configuration files
- Event-driven pipeline triggers
- Scheduling and dependency definitions

**`docs/`** - Documentation
- Technical documentation and architecture diagrams
- Runbooks and operational procedures
- User guides and API documentation

**`notebooks/`** - Analysis and exploration
- Jupyter notebooks for data exploration
- Ad-hoc analysis and investigation notebooks
- Schema definition and data profiling notebooks

**`tests/`** - Test suites
- Unit tests for core logic
- Integration tests for pipeline workflows
- Data validation tests

## Configuration Management

### Build and Deployment Configuration

CI/CD pipelines are configured using template-based Azure DevOps YAML files.

**Comprehensive documentation**: See [config.md](config.md) for complete build and deployment configuration reference including:
- build.yaml and deployment.yaml structure
- Template library organization
- Stage and job templates reference
- Variable groups and conditional execution
- Common patterns and troubleshooting

**Quick overview**:
- **build.yaml**: CI pipeline (linting, testing, dev deployments)
- **deployment.yaml**: CD pipeline (production deployments, runbooks)
- **Templates**: Reusable stages from `build-deploy-template-library/config/`

### Runbooks Configuration

The `config/runbooks.yaml` file defines the mapping between local runbook files and their published wiki filenames:

```yaml
docs/pipeline/runbook.md: Pipeline_Operations.md
docs/pricing/runbook.md: Pricing_Runbook.md
docs/troubleshooting/common-issues.md: Troubleshooting_Common_Issues.md
```

**Format**:
- **Key**: Relative path to the runbook file in the repository (e.g., `docs/pipeline/runbook.md`)
- **Value**: Target wiki filename (e.g., `Pipeline_Operations.md`)

**Usage**: Use this file to keep documentation synchronized between the repository and the wiki. Automation tools can read this configuration to automatically publish documentation updates.

### Environment-Specific Configuration

Configuration files should support multiple environments (dev, test, prod):

```yaml
# config/pipeline.yaml
environments:
  dev:
    database: dev_analytics
    cluster_size: small

  prod:
    database: prod_analytics
    cluster_size: large
```

## Databricks Development Standards

### Notebook Initialization Pattern

**CRITICAL**: All Databricks notebooks must follow this initialization pattern:

```python
# Cell 1: Initialize logging (ALWAYS FIRST)
from module_spark.databricks_util import initialize_notebook
logger = initialize_notebook("..")  # Path relative to project root
logger.setLevel("INFO")

# Cell 2: Import libraries AFTER initialize_notebook
import pyspark.sql.functions as f
from module_spark.dfops import spark, conf, env, write_func
```

**Initialize Notebook Path Parameter** (relative path to navigate back to project root):
- Root level notebooks: `logger = initialize_notebook(".")`
- First-level subfolder notebooks: `logger = initialize_notebook("..")`
- Nested subfolders: `logger = initialize_notebook("../..")` (count folders deep from root)

### PySpark Import Standards

**ALWAYS** use aliased imports instead of wildcard imports:

```python
# ✅ CORRECT
import pyspark.sql.functions as f
import pyspark.sql.types as t
from pyspark.sql import Window

# ❌ AVOID
from pyspark.sql.functions import *
```

Benefits: Prevents namespace pollution, makes code explicit, improves IDE support.

### Data Writing Standards

**ALWAYS** use `write_func()` for saving data to Delta tables:

```python
from module_spark.dfops import write_func, conf, env

DATABASE = "your_database_name"

write_func(
    dataframe,                              # PySpark DataFrame
    "delta",                                # Format (always "delta")
    "table_name",                           # Table path (no database prefix)
    "overwrite",                            # Write mode: "overwrite" or "append"
    conf[env]["bucket_ads"] + "/" + DATABASE,  # S3 path
    database=DATABASE,                      # Database name
    partition_by=("partition_col1", "partition_col2")  # Optional partitioning
)
```

### Temporary Table Pattern

**Use temporary tables instead of DataFrame caching** for better memory management:

```python
# Create temporary table with forward slash path
temp_table_path = "temp/analysis_data"
temp_table_name = temp_table_path.replace("/", "_")  # temp_analysis_data

write_func(dataframe, "delta", temp_table_path, "overwrite",
           conf[env]["bucket_ads"] + "/" + DATABASE, database=DATABASE)

# Access temporary table in subsequent cells
df = spark.table(f"{DATABASE}.{temp_table_name}")
```

**IMPORTANT**: DataFrame `.cache()` and `.persist()` methods **DO NOT WORK** reliably in VS Code Jupyter notebooks with local Spark sessions. Always use temporary tables instead.

## Parameter Handling

### For Databricks Notebooks (*.py files)

```python
# Define widgets with UPPERCASE parameter names
dbutils.widgets.text("RUN_DATE", "", "Run Date (YYYY-MM-DD)")
dbutils.widgets.dropdown("ENVIRONMENT", "dev", ["dev", "test", "prod"], "Environment")

# Retrieve parameters using get_command_line_arguments
from module_nonspark.common_util import get_command_line_arguments

kwargs = get_command_line_arguments(
    [logger.name],
    [
        ("RUN_DATE", True),       # Required parameter
        ("ENVIRONMENT", False),   # Optional parameter
    ],
    dbutils
)

run_date = kwargs["RUN_DATE"]
environment = kwargs.get("ENVIRONMENT", "dev")
```

### For VS Code Jupyter Notebooks (*.ipynb files)

```python
# Use environment variables instead of dbutils.widgets
import os

os.environ["RUN_DATE"] = "2024-01-01"  # UPDATE THIS
os.environ["ENVIRONMENT"] = "dev"

run_date = os.environ.get("RUN_DATE", "")
if not run_date:
    raise ValueError("RUN_DATE environment variable is required")
```

## Error Handling Standards

### Standardized Error Tagging

All assertions and error messages must follow standardized error tagging pattern:

```python
# ✅ CORRECT - Use assert with error tags in brackets
assert data.count() > 0, "[data_validation]: No data found in input table"

# ✅ CORRECT - Use ValueError with error tags
if validation_failed:
    logger.warning(f"Found {failed_count} validation failures")
    raise ValueError(
        "[data_validation]: Data quality check failed. "
        f"Found {failed_count} records that do not meet validation criteria."
    )
```

**Error tag naming**: Use lowercase with underscores (`[data_validation]`, `[missing_data]`, `[schema_mismatch]`). Match investigation notebook names when available.

**Always log before raising errors**:

```python
logger.warning(f"Data validation failed: {failed_count} records")
failed_records.limit(10).show()
raise ValueError(f"[data_validation]: {failed_count} records failed validation")
```

## Code Quality Standards

### Import Order

Follow this specific import order with blank lines between each group:

1. Standard Python packages (os, sys, datetime, etc.)
2. PyPI packages (pandas, numpy, pyspark, etc.)
3. Organization artifact packages (module_spark, module_nonspark, etc.)
4. Local repo modules

```python
# 1. Standard Python packages
import os
from datetime import datetime

# 2. PyPI packages
import pandas as pd
import pyspark.sql.functions as f
import pyspark.sql.types as t

# 3. Organization artifact packages
from module_spark.databricks_util import initialize_notebook
from module_spark.dfops import spark, conf, env

# 4. Local repo modules
from utils.data_processing import clean_data
from config.settings import DATABASE
```

### Formatting and Linting

- **Line Endings**: Always use LF (Unix-style), never CRLF (Windows-style)
- **Line Length**: 120 characters maximum
- **Code Formatter**: Black with 120-character line length
- **Linter**: Pylint with project-specific disabled rules for Databricks environment
- **Databricks Globals**: `dbutils`, `spark`, `display` are recognized as built-in variables

### Table and Column Validation

**CRITICAL**: All table and column names used in SQL queries must be validated against actual database schema. Never generate or assume table/column names.

**Workflow for unknown tables**:
1. Check existing schema documentation (e.g., `notebooks/tables_definition.ipynb`)
2. If not documented, investigate in a notebook:
```python
spark.sql("DESCRIBE TABLE schema.unknown_table").show()
spark.sql("SELECT * FROM schema.unknown_table LIMIT 5").show()
```
3. Document findings in schema reference notebook
4. Use verified schema information in your code

## Airflow Orchestration

Airflow DAG configurations are defined in YAML files in the `events/` directory. These files orchestrate Databricks and EMR workflows with scheduling, dependencies, and cluster specifications.

**Comprehensive documentation**: See [events.md](events.md) for complete Events Template YAML reference including:
- Complete template structure and field reference
- Workflow and job dependency patterns
- Cluster configuration and sizing guidelines
- Schedule expression examples
- Common patterns (daily ETL, multi-stage pipelines)
- Troubleshooting guide

### Quick Reference

**File naming**: `events/events_<project>_<component>.yaml`

**Basic structure**:
```yaml
event_parameters:
    project_tag: my-project
    activity_tag: data-science

rules:
    databricks-my-dag-name:
        airflow_state: ENABLED
        airflow_schedule_expression: '7 9 * * *'  # Daily at 9:07 AM
        email_failure:
            - team@example.com
        workflows:
            - workflow_name: my-workflow
              repo_name: my-repo
              git_branch:
                  prod: main
              dbruntime: 16.4.x-scala2.13
              input:
                  master:
                      primaryinstancetype: i3.2xlarge
                  core:
                      targetspotcapacity: 3
                      primaryinstancetype: i3.2xlarge
                  jobs:
                      - jobname: my_job
                        jobsource: notebooks/my_notebook.py
                        depends_on: []  # Job dependencies
```

**Common schedule expressions**:
- `'@once'` - Run once
- `'0 9 * * *'` - Daily at 9:00 AM
- `'7 9 2 * *'` - 2nd of month at 9:07 AM
- `'None'` - Manual trigger only

**Instance sizing**:
- Small: `i3.2xlarge` (8 vCPU, 61 GB)
- Medium: `r5.4xlarge` (16 vCPU, 128 GB)
- Large: `i3en.3xlarge` (12 vCPU, 96 GB), `n2-highmem-32` (32 vCPU, 256 GB)

## Documentation Standards

### Runbook Structure

All runbooks should follow a consistent structure:

```markdown
# [Pipeline/System Name] Runbook

## Overview
Brief description of the pipeline/system

## Prerequisites
- Required permissions
- Dependencies
- Configuration requirements

## Operational Procedures

### Daily Operations
Step-by-step procedures for routine tasks

### Monitoring
- Key metrics to monitor
- Dashboard links
- Alert thresholds

### Troubleshooting
Common issues and resolutions

## Emergency Procedures
Steps for handling critical failures

## References
- Related documentation
- Contact information
- Wiki links
```

### Maintaining Documentation

1. **Keep runbooks.yaml updated**: When adding new documentation, update `config/runbooks.yaml`
2. **Version control**: All documentation should be version controlled alongside code
3. **Wiki synchronization**: Use automated tools to sync documentation from repo to wiki
4. **Regular reviews**: Review documentation during sprint retrospectives

## Best Practices

### Data Processing

1. **Partition strategically**: Partition by date/time columns that align with query patterns
2. **Avoid small files**: Target 100MB-1GB per file for optimal performance
3. **Use Delta Lake**: Always use Delta format for data lakes (ACID transactions, time travel)
4. **Optimize joins**: Broadcast small tables, sort-merge for large tables

### Testing

1. **Unit test transformations**: Test business logic separately from Spark operations
2. **Data validation tests**: Assert data quality expectations (schema, counts, ranges)
3. **Integration tests**: Test end-to-end pipeline flows with sample data

### Performance

1. **Minimize shuffles**: Reduce operations that trigger data shuffling (groupBy, join)
2. **Filter early**: Apply filters as early as possible in the pipeline
3. **Use appropriate file formats**: Parquet for analytics, Delta for lakes
4. **Monitor execution plans**: Use `df.explain()` to understand query execution

## Project-Specific Adaptations

When using this template for a specific project:

1. **Create project CLAUDE.md**: Include project-specific architecture, business logic, and patterns
2. **Reference this file**: Add a reference to this file in your CLAUDE.md:
   ```markdown
   ## General Standards
   This project follows the organization's data science standards documented in
   `../build-deploy-template-library/claude-code/datascience.md`
   ```
3. **Override when needed**: Project-specific requirements override these general standards
4. **Document deviations**: If your project deviates from these standards, document why in CLAUDE.md
