---
name: azure-devops-workitems
description: Access and manage Azure DevOps work items, user stories, bugs, and tasks for the REVEE project. Query work items by ID, project, iteration, and area path. Create, update, and close work items. Search for work items across projects. Retrieve work item history and linked items. Perfect for sprint planning, status updates, bug tracking, and generating reports. Query REVEE-related tasks, billing issues, pricing bugs, and pipeline enhancements. Create technical debt items and track feature development.
allowed-tools:
  - Bash
  - Python
  - Read
  - Write
model: claude-sonnet-4-5
---

# Azure DevOps Work Items Skill

Interact with Azure DevOps work items for the REVEE (Revenue Engine) project.

## Setup

This skill requires Azure DevOps credentials. Set these environment variables in your shell or `.env` file:

```bash
export AZURE_DEVOPS_ORG_URL="https://dev.azure.com/your-organization"
export AZURE_DEVOPS_PROJECT="YourProjectName"
export AZURE_DEVOPS_PAT="your-personal-access-token"
```

### Generate a Personal Access Token (PAT)

1. Go to: `https://dev.azure.com/yourorg/_usersSettings/tokens`
2. Click **+ New Token**
3. Set name: "Claude Code - REVEE Project"
4. Select scopes: **Work Items (Read, Write, & Manage)**
5. Copy the generated token and save it as `AZURE_DEVOPS_PAT`

### Add to Project .env File

Create or update `c:\Users\dhuu\work\product-revee\.env`:

```bash
# Azure DevOps Integration
AZURE_DEVOPS_ORG_URL=https://dev.azure.com/your-organization
AZURE_DEVOPS_PROJECT=YourProjectName
AZURE_DEVOPS_TEAM=YourTeamName  # Optional - required for @CurrentIteration queries
AZURE_DEVOPS_PAT=your-pat-token-here
```

## Quick Start: Get My Work Items

The fastest way to see your assigned work items:

```bash
python scripts/get_my_workitems.py
```

This script will:
- Show all active work items assigned to you
- Filter by current iteration if `AZURE_DEVOPS_TEAM` is set
- Display ID, Type, Title, State, Iteration, Tags, and URL
- Limit results to 20 most recent items

**Example output:**
```
Querying work items for team 'EDA ML Ops' in current iteration...

Found 36 active work item(s) total.

Showing 20 most recent:

ID: 586803
Type: Task
Title: Investigate issue DaysBehindThresholdError on bs_billshock_v2
State: In Progress
Iteration: Data-and-AI\EDA ML Ops\EDA ML Ops 2026 05
Tags: None
URL: https://dev.azure.com/digital-it-apps/Data-and-AI/_workitems/edit/586803
```

## Usage Examples

### Query Work Items

**Get all active REVEE bugs:**
```bash
python scripts/azure_client.py query "SELECT [System.Id], [System.Title], [System.State], [System.AssignedTo] FROM WorkItems WHERE [System.WorkItemType] = 'Bug' AND [System.State] = 'Active' AND [System.AreaPath] UNDER 'REVEE'"
```

**Get current sprint tasks:**
```bash
python scripts/azure_client.py query "SELECT * FROM WorkItems WHERE [System.IterationPath] UNDER @CurrentIteration AND [System.WorkItemType] IN ('Task', 'User Story')"
```

**Get my assigned work items:**
```bash
python scripts/azure_client.py query "SELECT * FROM WorkItems WHERE [System.AssignedTo] = @Me AND [System.State] <> 'Closed'"
```

### Get Specific Work Item

```bash
python scripts/azure_client.py get 12345
```

### Create Work Items

**Create a bug:**
```bash
python scripts/azure_client.py create Bug "Billing period calculation incorrect for Feb 29" "The generate_billcycle_nb.py fails on leap years"
```

**Create a user story:**
```bash
python scripts/azure_client.py create "User Story" "Add support for new tariff type TOU-EV" "Need to implement TOU-EV rate calculations in pricing module"
```

**Create a task:**
```bash
python scripts/azure_client.py create Task "Update unit tests for billing_periods_logic.py" "Add test cases for lookback logic edge cases"
```

### Update Work Items

**Change state to Done:**
```bash
python scripts/azure_client.py update 12345 "System.State=Done"
```

**Reassign work item:**
```bash
python scripts/azure_client.py update 12345 "System.AssignedTo=user@company.com"
```

**Update multiple fields:**
```bash
python scripts/azure_client.py update 12345 "System.State=Active" "System.AssignedTo=user@company.com" "Microsoft.VSTS.Common.Priority=1"
```

### Get Work Item History

```bash
python scripts/azure_client.py history 12345
```

## Common WIQL Queries for REVEE

### Pricing Module Issues
```sql
SELECT * FROM WorkItems
WHERE [System.Tags] CONTAINS 'pricing'
AND [System.State] <> 'Closed'
```

### Pipeline Performance Issues
```sql
SELECT * FROM WorkItems
WHERE [System.Title] CONTAINS 'performance'
AND [System.AreaPath] UNDER 'REVEE\Pipeline'
```

### Technical Debt Items
```sql
SELECT * FROM WorkItems
WHERE [Microsoft.VSTS.Common.Priority] >= 2
AND [System.WorkItemType] = 'Technical Debt'
```

## Integration with REVEE Development Workflow

### When Creating Bugs from Validation Errors

When you encounter validation errors in REVEE notebooks (e.g., `[usage_mismatch]`, `[data_validation]`), you can create Azure DevOps bugs directly:

```python
# In notebooks/usage_mismatch.ipynb
if mismatch_count > 0:
    logger.warning(f"[usage_mismatch]: Found {mismatch_count} mismatches")

    # Create ADO bug
    import subprocess
    subprocess.run([
        "python",
        "../.claude/skills/azure-devops-workitems/scripts/azure_client.py",
        "create",
        "Bug",
        f"[usage_mismatch]: {mismatch_count} calendar usage mismatches",
        f"Investigation: notebooks/usage_mismatch.ipynb\\nRun ID: {run_id}"
    ])
```

### Tracking Pipeline Runs

Link work items to specific pipeline runs using tags:

```bash
python scripts/azure_client.py update 12345 "System.Tags=run_id:202602120900"
```

## Common Azure DevOps Field Names

| Field | Description |
|-------|-------------|
| `System.Title` | Work item title |
| `System.Description` | Detailed description |
| `System.State` | State (Active, Resolved, Closed, etc.) |
| `System.AssignedTo` | Assigned user |
| `System.AreaPath` | Area path (e.g., REVEE\Pricing) |
| `System.IterationPath` | Sprint/iteration |
| `System.Tags` | Comma-separated tags |
| `Microsoft.VSTS.Common.Priority` | Priority (1-4) |
| `Microsoft.VSTS.Common.Severity` | Severity for bugs |
| `Microsoft.VSTS.Scheduling.StoryPoints` | Story points |
| `Custom.CompletedWork` | Completed work hours (Tasks only) |
| `Microsoft.VSTS.Scheduling.RemainingWork` | Remaining work hours (Tasks only) |

## Troubleshooting

### Authentication Errors

```
[config_error]: Missing environment variables
```

**Solution:** Verify environment variables are set:
```bash
echo $AZURE_DEVOPS_ORG_URL
echo $AZURE_DEVOPS_PROJECT
echo $AZURE_DEVOPS_PAT
```

### API Rate Limiting

Azure DevOps allows 200 requests per minute. For batch operations, the client implements automatic throttling.

### WIQL Syntax Errors

```
[api_error]: Azure DevOps API (400): Invalid WIQL syntax
```

**Solution:** Validate your WIQL query syntax. Common issues:
- Missing quotes around string values
- Incorrect field names (use `System.State`, not `State`)
- Invalid operators (use `=`, not `==`)

## Development Notes

This skill follows REVEE project standards:
- **Line endings**: LF (Unix-style)
- **Error tagging**: `[error_tag]` pattern for all errors
- **Logging**: Uses standard Python logging module
- **Import order**: Standard library → PyPI packages → Local modules
