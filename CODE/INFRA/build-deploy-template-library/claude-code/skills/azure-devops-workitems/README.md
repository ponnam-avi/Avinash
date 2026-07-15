# Azure DevOps Work Items Skill

This Claude Code skill provides seamless integration with Azure DevOps work items for the REVEE project.

## Installation Status

✅ **Installed** - This skill is active in the current project.

## Quick Setup

### 1. Configure Environment Variables

Edit the `.env` file in the project root and set your Azure DevOps credentials:

```bash
AZURE_DEVOPS_ORG_URL=https://dev.azure.com/your-organization
AZURE_DEVOPS_PROJECT=YourProjectName
AZURE_DEVOPS_TEAM=YourTeamName  # Optional - for current iteration filtering
AZURE_DEVOPS_PAT=your-personal-access-token
```

### 2. Generate a Personal Access Token (PAT)

1. Navigate to: `https://dev.azure.com/yourorg/_usersSettings/tokens`
2. Click **+ New Token**
3. Name: "Claude Code - REVEE"
4. Scopes: Select **Work Items (Read, Write, & Manage)**
5. Expiration: Choose appropriate duration
6. Click **Create** and copy the token
7. Paste the token into `.env` as `AZURE_DEVOPS_PAT`

### 3. Verify Installation

```bash
# Test the API client directly
python .claude/skills/azure-devops-workitems/scripts/azure_client.py
```

If configured correctly, you should see the help message.

## Usage

### Automatic Activation

This skill activates automatically when you mention Azure DevOps-related terms in conversation:

**Example prompts:**
- "Show me all active bugs in Azure DevOps"
- "Create a work item for the billing period bug"
- "What work items are assigned to me?"
- "Update work item 12345 to Done"

### Quick Command: Get My Work Items

The fastest way to see your current work items:

```bash
python .claude/skills/azure-devops-workitems/scripts/get_my_workitems.py
```

**Features:**
- ✅ Shows all active work items assigned to you
- ✅ Filters by current iteration when `AZURE_DEVOPS_TEAM` is set
- ✅ Excludes Closed, Removed, and Done items
- ✅ Displays 20 most recent items
- ✅ Works with corporate proxy (SSL warnings disabled)
- ✅ Shows ID, Type, Title, State, Iteration, Tags, and clickable URL

**Configuration:**
Set `AZURE_DEVOPS_TEAM` in `.env` to filter by current iteration:
```bash
AZURE_DEVOPS_TEAM=EDA ML Ops
```

Without a team specified, it shows all active work items across all iterations.

### Manual Testing

You can also test the API client directly from the command line:

```bash
# Get a specific work item
python .claude/skills/azure-devops-workitems/scripts/azure_client.py get 12345

# Query active bugs
python .claude/skills/azure-devops-workitems/scripts/azure_client.py query "SELECT * FROM WorkItems WHERE [System.WorkItemType] = 'Bug' AND [System.State] = 'Active'"

# Create a bug
python .claude/skills/azure-devops-workitems/scripts/azure_client.py create Bug "Test bug title" "Test description"

# Update a work item
python .claude/skills/azure-devops-workitems/scripts/azure_client.py update 12345 "System.State=Done"

# Get work item history
python .claude/skills/azure-devops-workitems/scripts/azure_client.py history 12345
```

## REVEE-Specific Integration

### Linking Validation Errors to Work Items

When investigating validation errors (e.g., `[usage_mismatch]`, `[data_validation]`), you can create Azure DevOps bugs:

```python
# In notebooks/investigation_notebook.ipynb
if error_count > 0:
    logger.warning(f"[data_validation]: Found {error_count} validation errors")

    # Log the work item creation request to Claude
    print(f"Consider creating an ADO work item for this issue:")
    print(f"Title: [data_validation]: {error_count} records failed validation")
    print(f"Description: Investigation notebook: notebooks/investigation_notebook.ipynb")
    print(f"Run ID: {run_id}")
```

### Querying REVEE Work Items

Common WIQL queries for REVEE development:

**Active pricing module bugs:**
```sql
SELECT * FROM WorkItems
WHERE [System.AreaPath] UNDER 'REVEE\Pricing'
AND [System.WorkItemType] = 'Bug'
AND [System.State] <> 'Closed'
```

**Current sprint tasks:**
```sql
SELECT * FROM WorkItems
WHERE [System.IterationPath] UNDER @CurrentIteration
AND [System.WorkItemType] IN ('Task', 'User Story')
```

**My assigned items:**
```sql
SELECT * FROM WorkItems
WHERE [System.AssignedTo] = @Me
AND [System.State] NOT IN ('Closed', 'Resolved')
```

## Common Azure DevOps Fields

| Field | Description | Example Values |
|-------|-------------|----------------|
| `System.Title` | Work item title | "Fix billing period bug" |
| `System.Description` | Detailed description | "The generate_billcycle_nb.py..." |
| `System.State` | Current state | Active, Resolved, Closed |
| `System.AssignedTo` | Assigned user | user@company.com |
| `System.AreaPath` | Area path | REVEE\Pricing |
| `System.IterationPath` | Sprint/iteration | Sprint 1 |
| `System.Tags` | Tags (comma-separated) | pricing, bug, critical |
| `System.WorkItemType` | Type | Bug, Task, User Story |
| `Microsoft.VSTS.Common.Priority` | Priority (1-4) | 1 (high) to 4 (low) |

## Troubleshooting

### Issue: `[config_error]: Missing environment variables`

**Solution:** Verify environment variables are set correctly:

```bash
# Windows PowerShell
$env:AZURE_DEVOPS_ORG_URL
$env:AZURE_DEVOPS_PROJECT
$env:AZURE_DEVOPS_PAT

# Windows CMD
echo %AZURE_DEVOPS_ORG_URL%
echo %AZURE_DEVOPS_PROJECT%
echo %AZURE_DEVOPS_PAT%

# Git Bash / WSL
echo $AZURE_DEVOPS_ORG_URL
echo $AZURE_DEVOPS_PROJECT
echo $AZURE_DEVOPS_PAT
```

If variables aren't set, ensure `.env` is in the project root and restart your terminal/IDE.

### Issue: `[api_error]: 401 Unauthorized`

**Solution:** Your PAT may be expired or invalid. Generate a new token at:
`https://dev.azure.com/yourorg/_usersSettings/tokens`

### Issue: `[api_error]: 400 Bad Request` with WIQL queries

**Solution:** Check your WIQL syntax:
- Field names must use brackets: `[System.State]`
- String values need quotes: `'Active'`
- Use correct operators: `=` not `==`
- Use `UNDER` for path hierarchies: `[System.AreaPath] UNDER 'REVEE'`

### Issue: Rate limiting errors

**Solution:** The client automatically throttles to stay under 200 requests/minute. If you see rate limit warnings, consider:
- Reducing the number of work items queried
- Using more specific WIQL queries
- Adding delays between operations

## File Structure

```
.claude/skills/azure-devops-workitems/
├── SKILL.md                    # Skill definition and instructions
├── README.md                   # This file
└── scripts/
    ├── azure_client.py         # Python API client (executable)
    ├── get_my_workitems.py     # Quick script to view your assigned work items
    └── query_examples.json     # Sample WIQL queries
```

## Security Notes

- **Never commit `.env`** - It's already in `.gitignore`
- **Personal Access Tokens are sensitive** - Treat them like passwords
- **Token scope** - Only grant "Work Items" permissions (minimal required access)
- **Token expiration** - Set appropriate expiration dates and rotate tokens regularly

## Development Standards

This skill follows REVEE project conventions:
- ✅ LF line endings (Unix-style)
- ✅ Error tagging pattern: `[error_tag]`
- ✅ Import order: Standard → PyPI → Local
- ✅ Line length: 120 characters maximum
- ✅ Logging with Python `logging` module

## Support

For issues or questions:
1. Check this README and [SKILL.md](SKILL.md)
2. Review error messages and check troubleshooting section
3. Verify environment variables are set correctly
4. Test the API client directly from command line

## References

- [Azure DevOps REST API Documentation](https://learn.microsoft.com/en-us/rest/api/azure/devops/)
- [Work Items REST API](https://learn.microsoft.com/en-us/rest/api/azure/devops/wit/work-items)
- [WIQL Syntax Reference](https://learn.microsoft.com/en-us/azure/devops/boards/queries/wiql-syntax)
- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills)
