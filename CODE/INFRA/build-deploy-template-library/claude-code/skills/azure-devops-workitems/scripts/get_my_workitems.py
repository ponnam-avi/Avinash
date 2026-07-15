#!/usr/bin/env python3
"""Query Azure DevOps work items assigned to current user."""

import os
import urllib3
from azure.devops.connection import Connection
from azure.devops.v7_1.work_item_tracking.models import Wiql, TeamContext
from msrest.authentication import BasicAuthentication
from dotenv import load_dotenv

# Disable SSL warnings for corporate proxy
urllib3.disable_warnings(urllib3.exceptions.InsecureRequestWarning)

# Load environment variables
load_dotenv()

# Get ADO credentials from environment
org_url = os.getenv('AZURE_DEVOPS_ORG_URL')
project = os.getenv('AZURE_DEVOPS_PROJECT')
team = os.getenv('AZURE_DEVOPS_TEAM', '').strip()
pat = os.getenv('AZURE_DEVOPS_PAT')

if not all([org_url, project, pat]):
    raise ValueError("Missing required environment variables. Check .env file.")

# Create connection
credentials = BasicAuthentication('', pat)
connection = Connection(base_url=org_url, creds=credentials)

# Get work item tracking client
wit_client = connection.clients.get_work_item_tracking_client()

# Build query based on whether team is specified
if team:
    # Query for work items in current iteration
    wiql_query = f"""
    SELECT [System.Id], [System.Title], [System.State], [System.WorkItemType], [System.Tags], [System.IterationPath]
    FROM WorkItems
    WHERE [System.AssignedTo] = @Me
      AND [System.State] <> 'Closed'
      AND [System.State] <> 'Removed'
      AND [System.State] <> 'Done'
      AND [System.TeamProject] = '{project}'
      AND [System.IterationPath] UNDER @CurrentIteration
    ORDER BY [System.ChangedDate] DESC
    """
    print(f"Querying work items for team '{team}' in current iteration...\n")
else:
    # Query all active work items (no iteration filter)
    wiql_query = f"""
    SELECT [System.Id], [System.Title], [System.State], [System.WorkItemType], [System.Tags], [System.IterationPath]
    FROM WorkItems
    WHERE [System.AssignedTo] = @Me
      AND [System.State] <> 'Closed'
      AND [System.State] <> 'Removed'
      AND [System.State] <> 'Done'
      AND [System.TeamProject] = '{project}'
    ORDER BY [System.ChangedDate] DESC
    """
    print(f"Querying all active work items (set AZURE_DEVOPS_TEAM in .env to filter by current iteration)...\n")

# Execute query
wiql = Wiql(query=wiql_query)
if team:
    team_context = TeamContext(project=project, team=team)
    result = wit_client.query_by_wiql(wiql, team_context=team_context)
else:
    result = wit_client.query_by_wiql(wiql)

if not result.work_items:
    print("No active work items found.")
else:
    total_items = len(result.work_items)
    print(f"Found {total_items} active work item(s) total.\n")

    # Limit to first 20 most recent items
    limit = min(20, total_items)
    print(f"Showing {limit} most recent:\n")

    # Get work item details (batch max is 200)
    ids = [int(item.id) for item in result.work_items[:limit]]
    work_items = wit_client.get_work_items(ids=ids, fields=[
        "System.Id", "System.WorkItemType", "System.Title", "System.State",
        "System.IterationPath", "System.Tags",
        "Custom.CompletedWork",
        "Microsoft.VSTS.Scheduling.RemainingWork",
    ])

    for wi in work_items:
        fields = wi.fields
        wi_type = fields.get('System.WorkItemType', 'N/A')
        completed = fields.get('Custom.CompletedWork')
        remaining = fields.get('Microsoft.VSTS.Scheduling.RemainingWork')
        print(f"ID: {wi.id}")
        print(f"Type: {wi_type}")
        print(f"Title: {fields.get('System.Title', 'N/A')}")
        print(f"State: {fields.get('System.State', 'N/A')}")
        print(f"Iteration: {fields.get('System.IterationPath', 'N/A')}")
        print(f"Tags: {fields.get('System.Tags', 'None')}")
        if wi_type == 'Task':
            print(f"Completed Work: {completed if completed is not None else '-'}h")
            print(f"Remaining Work: {remaining if remaining is not None else '-'}h")
        print(f"URL: {org_url}/{project}/_workitems/edit/{wi.id}")
        print("-" * 80)
