#!/usr/bin/env python3
"""
Azure DevOps REST API client for Claude Code skills.
Handles authentication, API calls, and response parsing for work items.

Usage:
    python azure_client.py get <work_item_id>
    python azure_client.py query "<wiql_query>"
    python azure_client.py create <type> "<title>" "<description>"
    python azure_client.py update <work_item_id> "Field=Value" ...
    python azure_client.py history <work_item_id>
"""

import os
import sys
import json
import base64
import time
import logging
from typing import Optional, Dict, List, Any
import urllib.request
import urllib.error

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)


class AzureDevOpsClient:
    """Client for Azure DevOps REST API operations."""

    # Rate limiting configuration
    MAX_REQUESTS_PER_MINUTE = 200

    def __init__(self):
        """Initialize client with environment variables."""
        self.org_url = os.getenv("AZURE_DEVOPS_ORG_URL", "")
        self.project = os.getenv("AZURE_DEVOPS_PROJECT", "")
        self.pat = os.getenv("AZURE_DEVOPS_PAT", "")

        # Validate configuration
        if not self.org_url:
            raise ValueError(
                "[config_error]: AZURE_DEVOPS_ORG_URL environment variable not set. "
                "Set it to your Azure DevOps organization URL (e.g., https://dev.azure.com/myorg)"
            )
        if not self.project:
            raise ValueError(
                "[config_error]: AZURE_DEVOPS_PROJECT environment variable not set. "
                "Set it to your project name"
            )
        if not self.pat:
            raise ValueError(
                "[config_error]: AZURE_DEVOPS_PAT environment variable not set. "
                "Generate a Personal Access Token with Work Items scope at "
                f"{self.org_url}/_usersSettings/tokens"
            )

        self.api_version = "7.0"
        self.base_url = f"{self.org_url}/{self.project}/_apis"

        # Rate limiting state
        self._request_count = 0
        self._request_window_start = time.time()

        logger.info(f"Initialized Azure DevOps client for project: {self.project}")

    def _get_auth_header(self) -> str:
        """Generate Basic authentication header from PAT."""
        # Azure DevOps uses PAT as username with empty password
        credentials = base64.b64encode(f":{self.pat}".encode()).decode()
        return f"Basic {credentials}"

    def _check_rate_limit(self):
        """Implement rate limiting to stay under API limits."""
        elapsed = time.time() - self._request_window_start

        if elapsed >= 60:
            # Reset counter after 1 minute
            self._request_count = 0
            self._request_window_start = time.time()
        elif self._request_count >= self.MAX_REQUESTS_PER_MINUTE:
            # Wait until the minute is up
            sleep_time = 60 - elapsed
            logger.warning(
                f"[rate_limit]: Approaching rate limit ({self._request_count} requests). "
                f"Sleeping for {sleep_time:.1f} seconds"
            )
            time.sleep(sleep_time)
            self._request_count = 0
            self._request_window_start = time.time()

        self._request_count += 1

    def _make_request(
        self,
        endpoint: str,
        method: str = "GET",
        data: Optional[Any] = None,
        params: Optional[Dict[str, str]] = None,
        content_type: str = "application/json"
    ) -> Dict[str, Any]:
        """
        Make HTTP request to Azure DevOps API.

        Args:
            endpoint: API endpoint (relative to base_url)
            method: HTTP method (GET, POST, PATCH, DELETE)
            data: Request body for POST/PATCH
            params: Query parameters
            content_type: Content-Type header value

        Returns:
            Parsed JSON response

        Raises:
            RuntimeError: API call failed with error details
        """
        # Apply rate limiting
        self._check_rate_limit()

        # Build URL
        url = f"{self.base_url}/{endpoint}"

        # Add API version
        query_params = {"api-version": self.api_version}
        if params:
            query_params.update(params)

        param_str = "&".join(f"{k}={v}" for k, v in query_params.items())
        url = f"{url}?{param_str}"

        # Prepare request
        headers = {
            "Authorization": self._get_auth_header(),
            "Content-Type": content_type,
            "Accept": "application/json",
        }

        request_body = None
        if data:
            request_body = json.dumps(data).encode('utf-8')

        logger.debug(f"Request: {method} {url}")

        req = urllib.request.Request(
            url,
            data=request_body,
            headers=headers,
            method=method
        )

        try:
            with urllib.request.urlopen(req) as response:
                response_data = response.read().decode('utf-8')
                return json.loads(response_data) if response_data else {}
        except urllib.error.HTTPError as e:
            error_body = e.read().decode('utf-8')
            logger.error(f"API Error ({e.code}): {error_body}")
            raise RuntimeError(
                f"[api_error]: Azure DevOps API returned {e.code}: {error_body}"
            )
        except urllib.error.URLError as e:
            logger.error(f"Network error: {e}")
            raise RuntimeError(
                f"[network_error]: Failed to connect to Azure DevOps: {e}"
            )

    def get_workitem(self, work_item_id: int) -> Dict[str, Any]:
        """
        Retrieve a work item by ID.

        Args:
            work_item_id: Work item ID number

        Returns:
            Work item details with all fields and relations
        """
        logger.info(f"Fetching work item {work_item_id}")
        return self._make_request(
            f"wit/workitems/{work_item_id}",
            params={"$expand": "all"}
        )

    def query_workitems(
        self,
        wiql_query: str,
        top: int = 200
    ) -> List[Dict[str, Any]]:
        """
        Execute a WIQL (Work Item Query Language) query.

        Args:
            wiql_query: WIQL query string
            top: Maximum items to return (default: 200)

        Returns:
            List of matching work items with full details
        """
        logger.info(f"Executing WIQL query (top={top})")
        logger.debug(f"Query: {wiql_query}")

        query_data = {
            "query": wiql_query
        }

        result = self._make_request(
            "wit/wiql",
            method="POST",
            data=query_data
        )

        work_item_refs = result.get("workItems", [])
        total_count = len(work_item_refs)

        if total_count == 0:
            logger.info("Query returned no work items")
            return []

        # Limit to top N results
        work_item_refs = work_item_refs[:top]
        logger.info(f"Query returned {len(work_item_refs)} work items (total: {total_count})")

        # Fetch full details for each work item
        work_items = []
        for i, ref in enumerate(work_item_refs, 1):
            wi_id = ref["id"]
            try:
                logger.debug(f"Fetching work item {wi_id} ({i}/{len(work_item_refs)})")
                work_items.append(self.get_workitem(wi_id))
            except RuntimeError as e:
                logger.warning(f"Failed to fetch work item {wi_id}: {e}")

        return work_items

    def create_workitem(
        self,
        work_item_type: str,
        title: str,
        description: str = "",
        fields: Optional[Dict[str, Any]] = None
    ) -> Dict[str, Any]:
        """
        Create a new work item.

        Args:
            work_item_type: Type (Bug, User Story, Task, etc.)
            title: Work item title
            description: Work item description (optional)
            fields: Additional field values (optional)
                   Example: {"System.IterationPath": "Sprint 1", "System.Tags": "pricing"}

        Returns:
            Created work item details
        """
        logger.info(f"Creating {work_item_type}: {title}")

        # Prepare JSON Patch operations
        operations = [
            {
                "op": "add",
                "path": "/fields/System.Title",
                "value": title
            }
        ]

        if description:
            operations.append({
                "op": "add",
                "path": "/fields/System.Description",
                "value": description
            })

        # Add additional fields
        if fields:
            for field_name, field_value in fields.items():
                operations.append({
                    "op": "add",
                    "path": f"/fields/{field_name}",
                    "value": field_value
                })

        result = self._make_request(
            f"wit/workitems/${work_item_type}",
            method="POST",
            data=operations,
            content_type="application/json-patch+json"
        )

        created_id = result.get("id")
        logger.info(f"Created work item {created_id}")

        return result

    def update_workitem(
        self,
        work_item_id: int,
        updates: Dict[str, Any]
    ) -> Dict[str, Any]:
        """
        Update a work item's fields.

        Args:
            work_item_id: Work item ID
            updates: Dictionary of field updates
                    Example: {"System.State": "Done", "System.AssignedTo": "user@company.com"}

        Returns:
            Updated work item details
        """
        logger.info(f"Updating work item {work_item_id} with {len(updates)} changes")

        operations = []
        for field_name, field_value in updates.items():
            operations.append({
                "op": "add",
                "path": f"/fields/{field_name}",
                "value": field_value
            })

        result = self._make_request(
            f"wit/workitems/{work_item_id}",
            method="PATCH",
            data=operations,
            content_type="application/json-patch+json"
        )

        logger.info(f"Updated work item {work_item_id}")

        return result

    def get_workitem_history(self, work_item_id: int) -> List[Dict[str, Any]]:
        """
        Get revision history for a work item.

        Args:
            work_item_id: Work item ID

        Returns:
            List of revisions with change details
        """
        logger.info(f"Fetching history for work item {work_item_id}")

        result = self._make_request(
            f"wit/workitems/{work_item_id}/updates"
        )

        updates = result.get("value", [])
        logger.info(f"Found {len(updates)} revisions")

        return updates


def format_workitem_summary(work_item: Dict[str, Any]) -> str:
    """Format work item as readable summary."""
    fields = work_item.get("fields", {})
    wi_id = work_item.get("id")
    wi_type = fields.get("System.WorkItemType", "Unknown")
    title = fields.get("System.Title", "No title")
    state = fields.get("System.State", "Unknown")
    assigned_to = fields.get("System.AssignedTo", {})
    assigned_name = assigned_to.get("displayName", "Unassigned") if isinstance(assigned_to, dict) else "Unassigned"

    return (
        f"ID: {wi_id}\n"
        f"Type: {wi_type}\n"
        f"Title: {title}\n"
        f"State: {state}\n"
        f"Assigned To: {assigned_name}\n"
    )


def main():
    """CLI interface for Azure DevOps operations."""
    if len(sys.argv) < 2:
        print("Usage: azure_client.py <command> [args...]", file=sys.stderr)
        print("\nCommands:", file=sys.stderr)
        print("  get <work_item_id>", file=sys.stderr)
        print("  query \"<wiql_query>\" [top]", file=sys.stderr)
        print("  create <type> \"<title>\" [\"<description>\"]", file=sys.stderr)
        print("  update <work_item_id> \"Field=Value\" [\"Field2=Value2\" ...]", file=sys.stderr)
        print("  history <work_item_id>", file=sys.stderr)
        print("\nExamples:", file=sys.stderr)
        print("  get 12345", file=sys.stderr)
        print("  query \"SELECT * FROM WorkItems WHERE [System.State] = 'Active'\"", file=sys.stderr)
        print("  create Bug \"Title here\" \"Description here\"", file=sys.stderr)
        print("  update 12345 \"System.State=Done\" \"System.AssignedTo=user@company.com\"", file=sys.stderr)
        sys.exit(1)

    try:
        client = AzureDevOpsClient()
        command = sys.argv[1].lower()

        if command == "get":
            if len(sys.argv) < 3:
                print("[invalid_input]: Missing work item ID", file=sys.stderr)
                sys.exit(1)

            work_item_id = int(sys.argv[2])
            result = client.get_workitem(work_item_id)
            print(json.dumps(result, indent=2))

        elif command == "query":
            if len(sys.argv) < 3:
                print("[invalid_input]: Missing WIQL query", file=sys.stderr)
                sys.exit(1)

            wiql_query = sys.argv[2]
            top = int(sys.argv[3]) if len(sys.argv) > 3 else 200
            results = client.query_workitems(wiql_query, top=top)

            # Print summary
            print(f"Found {len(results)} work items:\n")
            for wi in results:
                print(format_workitem_summary(wi))
                print("-" * 60)

            # Print full JSON
            print("\nFull JSON output:")
            print(json.dumps(results, indent=2))

        elif command == "create":
            if len(sys.argv) < 4:
                print("[invalid_input]: Missing work item type or title", file=sys.stderr)
                sys.exit(1)

            work_item_type = sys.argv[2]
            title = sys.argv[3]
            description = sys.argv[4] if len(sys.argv) > 4 else ""

            result = client.create_workitem(work_item_type, title, description)
            print(f"Created work item {result['id']}")
            print(json.dumps(result, indent=2))

        elif command == "update":
            if len(sys.argv) < 4:
                print("[invalid_input]: Missing work item ID or updates", file=sys.stderr)
                sys.exit(1)

            work_item_id = int(sys.argv[2])
            updates = {}

            for arg in sys.argv[3:]:
                if "=" not in arg:
                    print(f"[invalid_input]: Invalid update format '{arg}'. Use 'Field=Value'", file=sys.stderr)
                    sys.exit(1)
                field, value = arg.split("=", 1)
                updates[field] = value

            result = client.update_workitem(work_item_id, updates)
            print(f"Updated work item {work_item_id}")
            print(json.dumps(result, indent=2))

        elif command == "history":
            if len(sys.argv) < 3:
                print("[invalid_input]: Missing work item ID", file=sys.stderr)
                sys.exit(1)

            work_item_id = int(sys.argv[2])
            results = client.get_workitem_history(work_item_id)
            print(json.dumps(results, indent=2))

        else:
            print(f"[invalid_input]: Unknown command: {command}", file=sys.stderr)
            sys.exit(1)

    except ValueError as e:
        print(f"Error: {e}", file=sys.stderr)
        sys.exit(1)
    except RuntimeError as e:
        print(f"Error: {e}", file=sys.stderr)
        sys.exit(1)
    except Exception as e:
        logger.exception("Unexpected error")
        print(f"[unexpected_error]: {e}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()
