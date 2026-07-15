# Events Template YAML Documentation

This document describes the standard format for Airflow DAG configuration files in the `events/` directory. These YAML files define Databricks and EMR workflow orchestration.

**Last Updated:** January 14, 2023

## Overview

Events YAML files configure Airflow DAGs that orchestrate Databricks or EMR workflows. Each file defines:
- DAG scheduling and execution parameters
- Workflow configurations and dependencies
- Cluster specifications for master and core nodes
- Job definitions with parameters and dependencies

## File Naming Convention

Events files should follow this naming pattern:
```
events/events_<project>_<component>.yaml
```

Examples:
- `events/events_product_revee_pipeline.yaml`
- `events/events_mdm_all.yaml`
- `events/events_product_revee_dataeng.yaml`

## Complete Template Structure

```yaml
event_parameters:
    project_tag: plant-fuel-use    # Project tag at the events file level
    activity_tag: data-engineering  # Activity tag at the events file level

rules:
    databricks-de-plantfueluse-one-time:  # Airflow DAG name
        airflow_state: ENABLED             # ENABLED or DISABLED
        execution_engine: databricks        # databricks or EMR (default: databricks)
        airflow_schedule_expression: '@once' # CRON expression or '@once', '@daily', etc.
        start_date: '2022-10-20'           # Start date for scheduled runs (YYYY-MM-DD)
        airflow_tags: []                   # Tags on Airflow DAG
        max_concurrent_runs: 1             # Maximum concurrent DAG executions (default: 1)
        email_notifications: []            # Email for both success and failure
        email_failure: []                  # Email only on failure

        workflows:
            - workflow_name: databricks-de-plantfueluse-1  # Databricks Workflow name
              repo_name: Enterprise%20Data%20And%20Analytics # Repository containing code

              # Git branch configuration (use either git_branch OR git_tag, not both)
              git_branch:
                  dev: branch_for_dev
                  stage: branch_for_stage
                  prod: master

              # Git tag configuration (only if git_branch not defined)
              git_tag:
                  dev: tag_for_dev
                  stage: tag_for_stage
                  prod: tag_for_prod

              project_tag: plant-fuel-use    # Workflow-level project tag (overrides file-level)
              activity_tag: data-engineering # Workflow-level activity tag (overrides file-level)
              timeout: 86400                 # Workflow timeout in seconds (default: 86400)
              email_notifications: []        # Email for both success and failure
              email_failure: []              # Email only on failure
              workflowparameters:            # Parameters added to all jobs in workflow
                  bucket: vivint
              dbruntime: 11.2.x-cpu-ml-scala2.12  # Databricks runtime version
              max_concurrent_runs: 1         # Maximum concurrent workflow executions (default: 1)

              # Vivint-specific: Use for jobs requiring special permissions
              workflow_type: vivint          # Enables vivint-level permissions and dev scheduling

              input:
                  master:  # Driver node configuration
                      ebsvolume: 500                    # EBS volume in GB (default: 32)
                      primaryinstancetype: r5.4xlarge   # Primary instance type (default: i3.xlarge)
                      secondaryinstancetype: r4.4xlarge # EMR only (default: i3.2xlarge)
                      timeoutduration: 60               # EMR only: spot timeout in minutes

                  core:  # Worker node configuration
                      ebsvolume: 100                    # EBS volume in GB (default: 32)
                      targetspotcapacity: 5             # Number of core nodes (default: 1)
                      primaryinstancetype: r5.4xlarge   # Primary instance type (default: i3.xlarge)
                      secondaryinstancetype: r4.4xlarge # EMR only (default: i3.2xlarge)
                      tertiaryinstancetype: r3.4xlarge  # EMR only (default: r5d.xlarge)
                      timeoutduration: 60               # EMR only: spot timeout in minutes

                  jobs:
                      - jobname: fuel-use-one-time-delete  # Job name within workflow

                        # EMR configuration (use args for EMR)
                        args:
                            - spark-submit
                            - --deploy-mode
                            - client
                            - /mnt/tmp/eda/job-dataeng/plant_fuel_use/fuel_use_one_time_delete.py

                        # Databricks configuration (use jobsource for Databricks)
                        jobsource: job_dataeng/plant_fuel_use/fuel_use_one_time_delete.py

                        jobparameters: {}              # Job-specific parameters
                        timeout: 86400                 # Job timeout in seconds (default: 86400)
                        max_retries: 0                 # Retry attempts on failure (default: 0)
                        min_retry_interval_millis: 200 # Milliseconds between retries (default: 200)
                        depends_on:                    # List of job dependencies
                            - prior_job_name

                      - jobname: fuel-use-one-time-delete-2
                        jobsource: job_dataeng/plant_fuel_use/fuel_use_one_time_delete.py
                        jobparameters: {}

            - workflow_name: databricks-de-plantfueluse-2
              activity_tag: data-engineering

              # Workflow-level dependencies
              job_dependency:
                  - databricks-de-plantfueluse-1  # List of workflow names this depends on
              trigger_rule: on_success            # on_success (default), all_success, all_done, all_failed
              start_date: '2022-10-20'

              input:
                  master:
                      ebsvolume: 500
                      primaryinstancetype: r5.4xlarge
                  core:
                      ebsvolume: 100
                      targetspotcapacity: 5
                      primaryinstancetype: r5.4xlarge
                  jobs:
                      - jobname: fuel-use-one-time-delete
                        jobsource: job_dataeng/plant_fuel_use/fuel_use_one_time_delete.py
                        jobparameters: {}

            - workflow_name: databricks-xxxx-yyyy-zzzzz
              airflow_workflow_type: DAG
              job_dependency:
                  - databricks-de-plantfueluse-2
              wait_for_completion: true  # true or false
```

## Field Reference

### Event Parameters (File Level)

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| `project_tag` | string | No | - | Project identifier used if workflow-level tag not specified |
| `activity_tag` | string | No | - | Activity category (e.g., data-engineering, data-science) |

### Rules (DAG Level)

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| `airflow_state` | string | Yes | - | ENABLED or DISABLED |
| `execution_engine` | string | No | databricks | databricks or EMR |
| `airflow_schedule_expression` | string | Yes | - | CRON expression or shortcut (@once, @daily, @hourly) |
| `start_date` | string | No | - | Start date for scheduled runs (YYYY-MM-DD) |
| `airflow_tags` | list | No | [] | Tags on Airflow DAG |
| `max_concurrent_runs` | int | No | 1 | Maximum concurrent DAG executions |
| `email_notifications` | list | No | [] | Emails for success and failure notifications |
| `email_failure` | list | No | [] | Emails for failure notifications only |
| `workflows` | list | Yes | - | List of workflow configurations |

### Workflow Configuration

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| `workflow_name` | string | Yes | - | Databricks workflow name |
| `repo_name` | string | Yes | - | Repository containing the code |
| `git_branch` | dict | No | - | Branch per environment (dev, stage, prod) |
| `git_tag` | dict | No | - | Tag per environment (use if git_branch not defined) |
| `project_tag` | string | No | - | Overrides file-level project_tag |
| `activity_tag` | string | No | - | Overrides file-level activity_tag |
| `timeout` | int | No | 86400 | Workflow timeout in seconds |
| `email_notifications` | list | No | [] | Emails for success and failure |
| `email_failure` | list | No | [] | Emails for failure only |
| `workflowparameters` | dict | No | {} | Parameters added to all jobs in workflow |
| `dbruntime` | string | No | - | Databricks runtime version |
| `max_concurrent_runs` | int | No | 1 | Maximum concurrent workflow executions |
| `workflow_type` | string | No | - | Set to 'vivint' for Vivint-specific permissions |
| `job_dependency` | list | No | [] | List of workflow names this workflow depends on |
| `trigger_rule` | string | No | on_success | on_success, all_success, all_done, all_failed |
| `airflow_workflow_type` | string | No | - | Set to 'DAG' for special DAG workflows |
| `wait_for_completion` | bool | No | - | Wait for dependent workflows to complete |
| `input` | dict | Yes | - | Cluster and jobs configuration |

### Cluster Configuration (input.master / input.core)

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| `ebsvolume` | int | No | 32 | EBS volume size in GB |
| `primaryinstancetype` | string | No | i3.xlarge | Primary instance type |
| `secondaryinstancetype` | string | No | i3.2xlarge | Secondary instance type (EMR only) |
| `tertiaryinstancetype` | string | No | r5d.xlarge | Tertiary instance type (EMR only, core only) |
| `targetspotcapacity` | int | No | 1 | Number of core nodes (core only) |
| `timeoutduration` | int | No | - | Spot instance timeout in minutes (EMR only) |

### Job Configuration

| Field | Type | Required | Default | Description |
|-------|------|----------|---------|-------------|
| `jobname` | string | Yes | - | Job name within workflow |
| `jobsource` | string | Yes* | - | Notebook path (Databricks only) |
| `args` | list | Yes* | - | Spark-submit arguments (EMR only) |
| `jobparameters` | dict | No | {} | Job-specific parameters |
| `timeout` | int | No | 86400 | Job timeout in seconds |
| `max_retries` | int | No | 0 | Number of retry attempts on failure |
| `min_retry_interval_millis` | int | No | 200 | Milliseconds to wait between retries |
| `depends_on` | list | No | [] | List of job names this job depends on |

*Required based on execution_engine: `jobsource` for Databricks, `args` for EMR

## Schedule Expression Examples

Common CRON expressions:

```yaml
# Shortcuts
'@once'    # Run once
'@hourly'  # Every hour
'@daily'   # Daily at midnight
'@weekly'  # Weekly on Sunday

# Custom CRON (minute hour day-of-month month day-of-week)
'0 9 * * *'      # Daily at 9:00 AM
'7 9 * * *'      # Daily at 9:07 AM
'0 14 * * 1'     # Every Monday at 2:00 PM
'7 9 2,16 * *'   # 2nd and 16th of month at 9:07 AM
'7 19 2 * *'     # 2nd of month at 7:19 PM
'None'           # Manual trigger only
```

## Common Instance Types

### AWS EC2 Instance Types

**Small workloads:**
- `i3.xlarge` - 4 vCPU, 30.5 GB RAM
- `i3.2xlarge` - 8 vCPU, 61 GB RAM

**Medium workloads:**
- `r5.4xlarge` - 16 vCPU, 128 GB RAM
- `r4.4xlarge` - 16 vCPU, 122 GB RAM

**Large workloads:**
- `i3en.3xlarge` - 12 vCPU, 96 GB RAM
- `r3.4xlarge` - 16 vCPU, 122 GB RAM

### GCP Instance Types

**Large workloads:**
- `n2-highmem-16` - 16 vCPU, 128 GB RAM
- `n2-highmem-32` - 32 vCPU, 256 GB RAM

## Workflow Dependencies and Trigger Rules

### Job Dependencies (within workflow)

Jobs within a workflow can depend on other jobs in the same workflow:

```yaml
jobs:
    - jobname: extract_data
      jobsource: notebooks/extract.py

    - jobname: transform_data
      jobsource: notebooks/transform.py
      depends_on:
          - extract_data  # Waits for extract_data to complete

    - jobname: load_data
      jobsource: notebooks/load.py
      depends_on:
          - transform_data
```

### Workflow Dependencies (between workflows)

Workflows can depend on other workflows in the same DAG:

```yaml
workflows:
    - workflow_name: pipeline-step-1
      input: {...}

    - workflow_name: pipeline-step-2
      job_dependency:
          - pipeline-step-1
      trigger_rule: on_success  # Options: on_success, all_success, all_done, all_failed
      input: {...}
```

**Trigger Rules:**
- `on_success` (default): Trigger if all dependencies succeeded
- `all_success`: Trigger only if all dependencies completed successfully
- `all_done`: Trigger when all dependencies complete (regardless of status)
- `all_failed`: Trigger only if all dependencies failed

## Best Practices

### Git Configuration

**Use git_branch for active development:**
```yaml
git_branch:
    dev: feature/my-feature
    stage: develop
    prod: main
```

**Use git_tag for stable releases:**
```yaml
git_tag:
    dev: v1.2.3-dev
    stage: v1.2.3-rc1
    prod: v1.2.3
```

### Cluster Sizing

1. **Start small**: Begin with smaller instance types and scale up based on profiling
2. **Use spot instances**: Core nodes use spot capacity by default for cost savings
3. **Monitor resources**: Check Spark UI to identify bottlenecks
4. **Scale core nodes**: Increase `targetspotcapacity` for data-parallel workloads

### Timeout Configuration

Set appropriate timeouts at multiple levels:

```yaml
workflows:
    - workflow_name: my-workflow
      timeout: 7200  # Workflow-level: 2 hours
      input:
          jobs:
              - jobname: quick-job
                timeout: 1800  # Job-level: 30 minutes

              - jobname: long-job
                timeout: 3600  # Job-level: 1 hour
```

### Email Notifications

Configure notifications at DAG or workflow level:

```yaml
rules:
    my-dag:
        email_failure:  # DAG-level failure notifications
            - team-dl@example.com
        workflows:
            - workflow_name: critical-workflow
              email_notifications:  # Workflow-level all notifications
                  - oncall@example.com
              email_failure:  # Workflow-level failure only
                  - team-lead@example.com
```

### Parameter Inheritance

Parameters flow from workflow to jobs:

```yaml
workflows:
    - workflow_name: my-workflow
      workflowparameters:
          environment: prod
          bucket: s3://my-bucket
      input:
          jobs:
              - jobname: my-job
                jobparameters:
                    table_name: my_table
                    # environment and bucket inherited from workflowparameters
```

## Common Patterns

### Daily ETL Pipeline

```yaml
rules:
    databricks-etl-daily:
        airflow_state: ENABLED
        airflow_schedule_expression: '0 6 * * *'  # 6 AM daily
        max_concurrent_runs: 1
        email_failure:
            - data-team@example.com
        workflows:
            - workflow_name: etl-daily
              repo_name: data-pipeline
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
                      - jobname: extract
                        jobsource: jobs/extract.py
                      - jobname: transform
                        jobsource: jobs/transform.py
                        depends_on: [extract]
                      - jobname: load
                        jobsource: jobs/load.py
                        depends_on: [transform]
```

### Multi-Stage Pipeline with Dependencies

```yaml
rules:
    databricks-complex-pipeline:
        airflow_state: ENABLED
        airflow_schedule_expression: '7 9 2 * *'  # Monthly on 2nd at 9:07 AM
        workflows:
            - workflow_name: stage-1-extract
              input:
                  jobs:
                      - jobname: extract_source_a
                        jobsource: jobs/extract_a.py
                      - jobname: extract_source_b
                        jobsource: jobs/extract_b.py

            - workflow_name: stage-2-transform
              job_dependency: [stage-1-extract]
              trigger_rule: on_success
              input:
                  jobs:
                      - jobname: transform_combined
                        jobsource: jobs/transform.py

            - workflow_name: stage-3-load
              job_dependency: [stage-2-transform]
              input:
                  jobs:
                      - jobname: load_warehouse
                        jobsource: jobs/load.py
```

## Troubleshooting

### Common Issues

**Issue: Job not starting**
- Check `airflow_state` is ENABLED
- Verify `start_date` is in the past
- Check cluster capacity and quotas

**Issue: Workflow timing out**
- Increase `timeout` at workflow or job level
- Check Spark UI for performance bottlenecks
- Consider scaling up cluster resources

**Issue: Dependency not triggering**
- Verify `depends_on` job names match exactly
- Check `trigger_rule` is appropriate
- Ensure dependent jobs completed successfully

**Issue: Git branch not found**
- Verify branch exists in repository
- Check branch name spelling in `git_branch`
- Ensure repository permissions are correct

## Reference

- **Wiki**: [Events Template YAML](https://dev.azure.com/digital-it-apps/Data-and-AI/_wiki/wikis/Enterprise-Data-And-Analytics.wiki/2967/Events-Template-YAML)
- **Example**: `events/events_mdm_all.yaml` (databricks-de-mdm-ucid-all-vivint)
- **Template Updated**: January 14, 2023
