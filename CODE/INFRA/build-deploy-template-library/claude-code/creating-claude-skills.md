# Creating Claude Code Skills: A Complete Guide

This guide provides step-by-step instructions for creating custom Claude Code skills with external API integration, using a real-world Azure DevOps work items skill as a comprehensive example.

## Reference Implementation

Throughout this guide, we reference a complete working implementation:
- **Project-specific**: `.claude/skills/azure-devops-workitems/`
- **Shared template**: `../build-deploy-template-library/claude-code/skills/azure-devops-workitems/`

Files in the reference implementation:
- `SKILL.md` - Skill definition with YAML frontmatter and instructions (~150 lines)
- `scripts/azure_client.py` - Complete Python API client (~350 lines)
- `README.md` - Comprehensive documentation and usage guide (~200 lines)

Instead of duplicating code in this guide, we reference these files directly. Use them as templates for your own skills.

## Table of Contents

- [What Are Claude Skills?](#what-are-claude-skills)
- [Skill Architecture](#skill-architecture)
- [Planning Your Skill](#planning-your-skill)
- [Using Claude to Build Skills](#using-claude-to-build-skills)
- [Step-by-Step Implementation](#step-by-step-implementation)
- [Best Practices](#best-practices)
- [Testing and Debugging](#testing-and-debugging)
- [Common Patterns](#common-patterns)
- [Troubleshooting](#troubleshooting)
- [Additional Resources](#additional-resources)

---

## What Are Claude Skills?

Claude Code skills are self-contained packages that extend Claude's capabilities by providing:
- **Specialized knowledge** and context for specific domains or tools
- **External API integrations** through executable scripts
- **Automatic activation** based on semantic matching of user intent
- **Tool access control** via allowed-tools configuration

### Key Characteristics

- **No explicit invocation required**: Skills activate automatically when Claude detects relevant context
- **Isolated context**: Each skill has its own instructions and tools
- **Reusable**: Skills can be shared across projects or teams
- **Secure**: Credentials managed via environment variables

### When to Create a Skill

Create a skill when you need to:
- ✅ Integrate with external APIs or services (GitHub, JIRA, Azure DevOps, etc.)
- ✅ Provide specialized domain knowledge that Claude should have in specific contexts
- ✅ Execute complex workflows that require multiple tool calls
- ✅ Abstract common patterns used across multiple projects

Don't create a skill if:
- ❌ The task is a one-time operation
- ❌ The functionality already exists in Claude's base capabilities
- ❌ The context is too narrow and won't be reused

---

## Skill Architecture

### Directory Structure

```
~/.claude/skills/your-skill-name/          # Global installation
.claude/skills/your-skill-name/            # Project-specific installation
├── SKILL.md                               # Skill definition (required)
├── README.md                              # Documentation (recommended)
├── scripts/                               # Executable scripts (optional)
│   ├── api_client.py                      # Main API client
│   └── helper_script.sh                   # Helper utilities
├── references/                            # Reference materials (optional)
│   └── api_documentation.md
└── assets/                                # Files used in outputs (optional)
    └── template.json
```

### SKILL.md Format

The `SKILL.md` file contains YAML frontmatter followed by markdown instructions:

```markdown
---
name: skill-name
description: Third-person description of what the skill does (1024 chars max)
allowed-tools:
  - Bash
  - Python
  - Read
  - Write
model: claude-sonnet-4-5
---

# Skill Title

Detailed instructions for Claude on how to use this skill...
```

---

## Planning Your Skill

### 1. Define the Purpose

**Example: Azure DevOps Work Items Skill**

**Goal**: Enable Claude to query, create, and update Azure DevOps work items without manual API calls.

**User scenarios**:
- "Show me all bugs assigned to me"
- "Create a task for implementing feature X"
- "What work items are in the current sprint?"
- "Update work item 12345 to Done"

### 2. Identify Required Components

For our Azure DevOps skill:
- ✅ **API authentication**: Personal Access Token (PAT)
- ✅ **REST API client**: Python script to make API calls
- ✅ **WIQL support**: Work Item Query Language for advanced queries
- ✅ **CRUD operations**: Get, query, create, update work items
- ✅ **Environment configuration**: Org URL, project name, credentials

### 3. Design the Description Field

The `description` field is **critical** for activation. It should:
- Use the full 1,024 character limit
- Include specific user phrases that trigger the skill
- Use third-person declarative statements
- Cover all major use cases

**Example (Azure DevOps):**
```
Access and manage Azure DevOps work items, user stories, bugs, and tasks.
Query work items by ID, project, iteration, and area path. Create, update,
and close work items. Search for work items across projects. Retrieve work
item history and linked items. Perfect for sprint planning, status updates,
bug tracking, and generating reports.
```

**Trigger phrases included**: "work items", "bugs", "tasks", "sprint planning", "status updates", "query", "create", "update"

---

## Using Claude to Build Skills

Claude Code itself is an excellent tool for creating skills. This section shows how to leverage Claude prompts to generate, validate, and refine your skill implementation.

### Prompting Strategy

**Start with a comprehensive request** that includes all context:

```
I want to create a Claude Code skill to integrate with [Service Name] API.

Requirements:
- Authentication: [API key / OAuth / PAT]
- Main operations: [list operations]
- API documentation: [URL or attach docs]
- Example API calls: [show curl examples]

Please help me create:
1. The SKILL.md file with frontmatter and instructions
2. A Python API client script using standard library only
3. Error handling with tagged error messages
4. Rate limiting for [X] requests per minute
5. README.md with setup and usage instructions
```

### Iterative Development with Claude

**Phase 1: Generate Initial Structure**

```
Create the directory structure and SKILL.md file for a [Service] integration skill.
The skill should activate when users mention [trigger phrases].
Include these operations: [list operations]
```

Claude will generate the initial structure with YAML frontmatter.

**Phase 2: Implement API Client**

```
Create a Python API client for [Service] API that:
- Uses only standard library (urllib, json, base64)
- Implements these methods: [list methods]
- Includes error tagging pattern [error_tag]: message
- Has rate limiting for [X] requests/minute
- Provides CLI interface for testing

Use this API documentation: [paste or attach docs]
```

**Phase 3: Add Error Handling**

```
Review the API client and improve error handling:
- Add specific error tags for different failure modes
- Include retry logic with exponential backoff
- Handle network timeouts gracefully
- Validate all required environment variables with helpful messages
```

**Phase 4: Generate Documentation**

```
Create a comprehensive README.md for this skill including:
- Setup instructions with PAT/API key generation steps
- Environment variable configuration
- Usage examples (both automatic activation and CLI testing)
- Common field/query reference
- Troubleshooting section
```

**Phase 5: Optimize Description Field**

```
Review and optimize the SKILL.md description field to maximize activation rate.
Current description: [paste current description]

Add trigger phrases for these scenarios:
- [list user scenarios]

Use the full 1,024 character limit.
```

### Example: Building Azure DevOps Skill with Claude

Here's a real conversation flow for creating the Azure DevOps skill:

**Prompt 1: Initial request**
```
Create a Claude Code skill to access Azure DevOps work items.

Requirements:
- Query work items using WIQL
- Get, create, update work items
- Authentication via Personal Access Token
- API: https://learn.microsoft.com/en-us/rest/api/azure/devops/
- Rate limit: 200 requests/minute

Create the SKILL.md and Python API client.
```

**Claude's Response:**
- Generates SKILL.md with frontmatter
- Creates Python client with AzureDevOpsClient class
- Includes authentication, rate limiting, error handling

**Prompt 2: Add features**
```
Add these capabilities to the Azure DevOps client:
- Get work item history/revisions
- Query with pagination support
- Batch operations for creating multiple items
- Response caching with 5-minute TTL
```

**Prompt 3: Improve activation**
```
Optimize the description field for these user phrases:
- "show me sprint tasks"
- "create a bug for the issue"
- "what's assigned to me"
- "update work item status"

Use all 1,024 characters and include domain terms like:
user stories, product backlog items, iterations, sprints
```

**Prompt 4: Add project-specific integration**
```
Add REVEE-specific examples to SKILL.md:
- Query for items tagged "revee"
- Filter by board lane "Revee"
- Get current sprint items in "EDA ML Ops" backlog
- Common queries for pricing bugs, pipeline issues
```

### Validating Implementation with Claude

**Test the YAML frontmatter:**
```
Validate this SKILL.md frontmatter for syntax errors:

[paste frontmatter]

Check:
- YAML syntax is valid
- name field is lowercase with hyphens only
- description uses full 1,024 chars
- allowed-tools list is properly formatted
```

**Test the API client:**
```
Review this Python API client for issues:

[paste code]

Check for:
- Standard library usage only (no requests/httpx)
- Proper error tagging [error_tag]: message
- Rate limiting implementation
- Environment variable validation
- CLI interface for testing
```

**Test error handling:**
```
Add comprehensive error handling for these scenarios:
- Missing environment variables
- Invalid authentication (401)
- Rate limiting (429)
- Network timeouts
- Invalid API responses
- Malformed queries
```

### Debugging with Claude

**When skill doesn't activate:**
```
My skill isn't activating when I say "[user phrase]".

Current description:
[paste description]

Help me:
1. Identify missing trigger phrases
2. Rewrite to use all 1,024 characters
3. Add more specific action verbs
4. Include domain terminology
```

**When API calls fail:**
```
The API client is returning this error:
[paste error]

Here's the relevant code:
[paste code]

Debug the issue and suggest fixes.
```

**When environment variables aren't found:**
```
I'm getting [config_error]: VARIABLE not set

Environment setup:
- .env file exists at [path]
- Contains: [paste relevant lines]
- Running from: [directory]

Why aren't the variables loading?
```

### Automated Testing Generation

**Request unit tests:**
```
Generate pytest unit tests for this API client:

[paste API client code]

Include tests for:
- Client initialization with valid/invalid credentials
- Each API method (get, query, create, update)
- Error conditions (401, 429, network errors)
- Rate limiting logic
- Mock API responses
```

**Request integration tests:**
```
Create an integration test script that:
- Tests the skill end-to-end with real API calls
- Uses test environment credentials
- Validates CRUD operations work correctly
- Checks error handling with invalid inputs
- Measures activation success rate
```

### Best Practices for Claude-Assisted Development

**1. Provide complete context:**
```
✅ Good prompt:
"Create API client for GitHub Issues API using urllib.
Authentication: Bearer token from GITHUB_TOKEN env var.
Methods: list_issues(repo), create_issue(repo, title, body), close_issue(issue_id).
Rate limit: 5000/hour. Include exponential backoff for 403 responses.
Reference: https://docs.github.com/en/rest/issues"

❌ Poor prompt:
"Make a GitHub API client"
```

**2. Iterate incrementally:**
- Start with basic structure
- Add one feature at a time
- Validate each addition
- Refine based on testing

**3. Request specific patterns:**
```
"Use the same error handling pattern as the Azure DevOps skill:
[paste pattern example]"

"Follow the rate limiting approach from:
[paste code example]"
```

**4. Ask for explanations:**
```
"Explain why this API client uses urllib instead of requests"
"Why is the description field limited to 1,024 characters?"
"What's the benefit of using error tags?"
```

**5. Request improvements:**
```
"Review this code for:
- Security issues (credential handling, input validation)
- Performance problems (unnecessary requests, missing caching)
- Code quality (error handling, logging, documentation)"
```

### Example Session: Complete Skill Creation

Here's a complete conversation flow showing how to create a skill from scratch:

**Session Start:**
```
User: I want to create a Claude skill for JIRA. Help me plan it out.

Claude: Let me help you plan a JIRA integration skill. First, let's identify:
1. What operations do you need? (create issues, query, update, etc.)
2. What authentication method? (API token, OAuth, etc.)
3. What's your typical use case? (sprint planning, bug tracking, etc.)
4. What JIRA fields are most important? (status, assignee, sprint, etc.)

[Interactive planning conversation]
```

**Phase 1: Structure**
```
User: Create the SKILL.md with frontmatter for JIRA integration.
Operations: query issues, create issues, update status, add comments.
Auth: API token via JIRA_API_TOKEN environment variable.

Claude: [Generates SKILL.md with comprehensive description]

User: Add more trigger phrases for "show my issues", "create bug", "update ticket".

Claude: [Updates description field with additional phrases]
```

**Phase 2: Implementation**
```
User: Create the Python API client using standard library only.
API docs: https://developer.atlassian.com/cloud/jira/platform/rest/v3/

Claude: [Generates jira_client.py with JiraClient class]

User: Add pagination support for queries that return more than 100 results.

Claude: [Adds pagination logic with example]
```

**Phase 3: Enhancement**
```
User: Add response caching with 5-minute TTL for GET requests.

Claude: [Adds caching implementation]

User: Add JQL query builder helper methods for common queries.

Claude: [Creates helper methods for common JQL patterns]
```

**Phase 4: Documentation**
```
User: Create comprehensive README.md with setup instructions.

Claude: [Generates README with examples]

User: Add troubleshooting section for common issues.

Claude: [Adds troubleshooting section]
```

**Phase 5: Testing**
```
User: Generate pytest unit tests for the API client.

Claude: [Creates test_jira_client.py]

User: Create a test script I can run manually to verify the setup.

Claude: [Creates verify_setup.sh script]
```

**Final Review:**
```
User: Review the complete skill for:
- Security issues
- Missing error handling
- Documentation gaps
- Activation optimization opportunities

Claude: [Provides comprehensive review with suggestions]
```

### Tips for Efficient Skill Development

**Use Claude to generate boilerplate:**
- Directory structure
- YAML frontmatter templates
- CLI argument parsing
- Error handling patterns
- Logging configuration

**Use Claude to validate:**
- YAML syntax
- Python code quality
- Error handling completeness
- Documentation clarity

**Use Claude to optimize:**
- Description field for activation rate
- API client for performance
- Error messages for clarity
- Documentation for usability

**Use Claude to debug:**
- Activation issues
- API integration problems
- Environment configuration
- Rate limiting errors

### Common Claude Prompts for Skills

**Generate skill structure:**
```
Create a Claude Code skill directory structure for [service] with:
- SKILL.md with frontmatter
- scripts/api_client.py
- README.md
- .env.example
```

**Optimize description:**
```
Optimize this skill description to 1,024 chars with max activation rate:
[paste current description]
Target phrases: [list phrases]
```

**Add error handling:**
```
Add comprehensive error handling to this code with tagged errors:
[paste code]
```

**Generate tests:**
```
Create pytest unit tests for:
[paste code to test]
```

**Generate documentation:**
```
Create a comprehensive README.md for this skill:
[describe skill purpose and functionality]
```

**Review for issues:**
```
Review this skill implementation for:
- Security issues
- Performance problems
- Missing error handling
- Documentation gaps
```

By leveraging Claude throughout the development process, you can rapidly create robust, well-documented skills with best practices built in from the start.

---

## Step-by-Step Implementation

### Step 1: Create the Skill Directory Structure

```bash
# Choose installation location
# Global: Available in all Claude Code sessions
mkdir -p ~/.claude/skills/azure-devops-workitems/scripts

# Project-specific: Only available in current project
mkdir -p .claude/skills/azure-devops-workitems/scripts
```

**Decision factors**:
- Use **global** for general-purpose skills (git helpers, API clients)
- Use **project-specific** for domain-specific integrations (your company's internal APIs)

### Step 2: Create SKILL.md

Create `SKILL.md` with frontmatter and instructions.

**Reference implementation**: See the complete Azure DevOps skill at:
- `.claude/skills/azure-devops-workitems/SKILL.md` (project-specific)
- Or: `../build-deploy-template-library/claude-code/skills/azure-devops-workitems/SKILL.md` (shared)

**Key sections to include**:

1. **YAML Frontmatter** (required):
```yaml
---
name: skill-name
description: [Comprehensive 1,024 char description with trigger phrases]
allowed-tools:
  - Bash
  - Python
  - Read
  - Write
model: claude-sonnet-4-5
---
```

2. **Setup Instructions**: How to configure environment variables and generate API credentials

3. **Usage Examples**: Both automatic activation and CLI testing commands

4. **Field Reference**: Common API fields users will work with

5. **Troubleshooting**: Common issues and solutions

### Step 3: Implement the API Client Script

Create `scripts/api_client.py` with complete API functionality.

**Reference implementation**: See the complete API client at:
- `.claude/skills/azure-devops-workitems/scripts/azure_client.py`

**Key components to implement**:

1. **Client Class** with:
   - Environment variable validation in `__init__()`
   - Authentication header generation
   - Rate limiting logic
   - Generic `_make_request()` method

2. **API Methods**:
   - `get_workitem(id)` - Retrieve single item
   - `query_workitems(query)` - Execute queries
   - `create_workitem(type, title, description)` - Create new items
   - `update_workitem(id, updates)` - Update fields

3. **CLI Interface** in `main()`:
   - Command parsing (get, query, create, update)
   - Argument validation
   - JSON output formatting

4. **Error Handling**:
   - Tagged errors: `[config_error]`, `[api_error]`, `[network_error]`
   - Helpful error messages with resolution steps

**Key implementation patterns from the reference**:

```python
# Example: Environment variable validation
if not self.org_url:
    raise ValueError("[config_error]: AZURE_DEVOPS_ORG_URL not set")

# Example: Rate limiting
def _check_rate_limit(self):
    if self._request_count >= self.MAX_REQUESTS_PER_MINUTE:
        time.sleep(60 - elapsed)
    self._request_count += 1

# Example: Error tagging
except urllib.error.HTTPError as e:
    raise RuntimeError(f"[api_error]: API returned {e.code}: {error_body}")
```

**Important patterns**:
- ✅ **Standard library only**: No external dependencies (urllib, json, base64)
- ✅ **Error tagging**: Consistent `[error_tag]: message` format
- ✅ **Rate limiting**: Automatic throttling to respect API limits
- ✅ **Type hints**: Clear function signatures for all methods

### Step 4: Configure Environment Variables

Add credentials to project `.env` file or shell profile:

```bash
# In .env file (project-specific)
AZURE_DEVOPS_ORG_URL=https://dev.azure.com/your-org
AZURE_DEVOPS_PROJECT=YourProject
AZURE_DEVOPS_PAT=your-pat-token

# Or in ~/.bashrc / ~/.zshrc (global)
export AZURE_DEVOPS_ORG_URL="https://dev.azure.com/your-org"
export AZURE_DEVOPS_PROJECT="YourProject"
export AZURE_DEVOPS_PAT="your-pat-token"
```

**Security best practices**:
- ✅ Never commit credentials to git (add `.env` to `.gitignore`)
- ✅ Use least-privilege scopes (only required permissions)
- ✅ Set token expiration dates
- ✅ Rotate tokens regularly
- ✅ Use separate tokens for different environments

### Step 5: Create Supporting Documentation

Create `README.md` with comprehensive usage guide.

**Reference implementation**: See the complete documentation at:
- `.claude/skills/azure-devops-workitems/README.md`

**Required sections**:

1. **Installation**: Where the skill is installed
2. **Setup**: Step-by-step credential configuration
3. **Usage**: Both automatic activation and manual CLI testing
4. **Troubleshooting**: Common issues with solutions
5. **File Structure**: Overview of skill components

### Step 6: Test the Skill

**1. Test the script directly:**
```bash
# Make script executable
chmod +x scripts/azure_client.py

# Test help message
python scripts/azure_client.py

# Test API connection
python scripts/azure_client.py get 12345
```

**2. Test automatic activation:**

Start a new Claude Code session and try:
```
"Show me all active bugs in Azure DevOps"
```

Claude should automatically invoke the skill and execute the appropriate query.

**3. Debug activation issues:**

If the skill doesn't activate:
- Check the `description` field includes trigger phrases
- Verify the skill directory is in the correct location
- Restart Claude Code to reload skills
- Check for syntax errors in `SKILL.md` frontmatter

---

## Best Practices

### 1. Description Field Optimization

The description field determines when your skill activates. Maximize effectiveness:

**✅ Good description (80-84% activation rate):**
```yaml
description: Access and manage Azure DevOps work items, user stories, bugs, and tasks. Query work items by ID, project, iteration, and area path. Create, update, and close work items. Search for work items across projects. Retrieve work item history and linked items. Perfect for sprint planning, status updates, bug tracking, and generating reports.
```

**❌ Poor description (20-30% activation rate):**
```yaml
description: Helps with Azure DevOps
```

**Tips**:
- Use all 1,024 characters available
- Include specific action verbs: query, create, update, delete, search
- Include domain-specific terms: work items, bugs, user stories, sprints
- Include use cases: "Perfect for sprint planning, bug tracking..."
- Use third-person: "Accesses..." not "helps you access..."

### 2. Error Handling Pattern

Use consistent error tagging for debugging:

```python
# Configuration errors
if not api_key:
    raise ValueError("[config_error]: API key not set")

# API errors
except HTTPError as e:
    raise RuntimeError(f"[api_error]: API returned {e.code}: {e.msg}")

# Network errors
except URLError as e:
    raise RuntimeError(f"[network_error]: Failed to connect: {e}")

# Input validation
if not work_item_id.isdigit():
    raise ValueError("[invalid_input]: Work item ID must be numeric")
```

**Error tag naming conventions**:
- Use lowercase with underscores
- Be specific but concise
- Common tags: `[config_error]`, `[api_error]`, `[network_error]`, `[invalid_input]`, `[rate_limit]`

### 3. Rate Limiting Strategy

Implement rate limiting to respect API quotas:

```python
class APIClient:
    MAX_REQUESTS_PER_MINUTE = 200

    def __init__(self):
        self._request_count = 0
        self._window_start = time.time()

    def _check_rate_limit(self):
        elapsed = time.time() - self._window_start

        if elapsed >= 60:
            # Reset counter
            self._request_count = 0
            self._window_start = time.time()
        elif self._request_count >= self.MAX_REQUESTS_PER_MINUTE:
            # Wait until window expires
            sleep_time = 60 - elapsed
            logger.warning(f"Rate limit reached. Sleeping {sleep_time:.1f}s")
            time.sleep(sleep_time)
            self._request_count = 0
            self._window_start = time.time()

        self._request_count += 1
```

### 4. Logging Best Practices

Use structured logging for debugging:

```python
import logging

logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# Log important operations
logger.info(f"Fetching work item {work_item_id}")
logger.debug(f"Request: GET {url}")
logger.warning(f"Rate limit approaching: {self._request_count} requests")
logger.error(f"API error: {error_message}")
```

### 5. Dependency Management

**Prefer standard library** to avoid dependency issues:

**✅ Standard library (recommended):**
```python
import urllib.request  # HTTP requests
import json           # JSON parsing
import base64         # Encoding
import os             # Environment variables
```

**❌ External dependencies (problematic):**
```python
import requests       # May not be available
import httpx          # May not be available
```

**When external dependencies are necessary**:
1. Document in README.md
2. Provide installation instructions
3. Handle `ImportError` gracefully

### 6. CLI Interface Design

Make scripts testable from command line:

```python
def main():
    """CLI interface for testing."""
    if len(sys.argv) < 2:
        print("Usage: script.py <command> [args...]")
        print("\nCommands:")
        print("  get <id>")
        print("  create <args...>")
        sys.exit(1)

    command = sys.argv[1]

    if command == "get":
        result = api_call(sys.argv[2])
        print(json.dumps(result, indent=2))
    elif command == "create":
        result = api_call(sys.argv[2], sys.argv[3])
        print(json.dumps(result, indent=2))

if __name__ == "__main__":
    main()
```

### 7. Tool Restrictions

Use `allowed-tools` to limit skill capabilities:

```yaml
# Minimal (read-only skill)
allowed-tools:
  - Bash
  - Read

# Standard (API integration)
allowed-tools:
  - Bash
  - Python
  - Read
  - Write

# Full access (advanced operations)
allowed-tools:
  - Bash
  - Python
  - Read
  - Write
  - Edit
  - Glob
  - Grep
```

**Security principle**: Grant minimum required permissions.

---

## Testing and Debugging

### Unit Testing the API Client

Create `tests/test_azure_client.py`:

```python
import unittest
from unittest.mock import patch, MagicMock
import sys
import os

# Add parent directory to path
sys.path.insert(0, os.path.join(os.path.dirname(__file__), '..', 'scripts'))

from azure_client import AzureDevOpsClient


class TestAzureDevOpsClient(unittest.TestCase):

    @patch.dict(os.environ, {
        'AZURE_DEVOPS_ORG_URL': 'https://dev.azure.com/test',
        'AZURE_DEVOPS_PROJECT': 'TestProject',
        'AZURE_DEVOPS_PAT': 'test-token'
    })
    def test_client_initialization(self):
        """Test client initializes with environment variables."""
        client = AzureDevOpsClient()
        self.assertEqual(client.org_url, 'https://dev.azure.com/test')
        self.assertEqual(client.project, 'TestProject')

    @patch.dict(os.environ, {}, clear=True)
    def test_missing_env_vars(self):
        """Test error when environment variables missing."""
        with self.assertRaises(ValueError) as context:
            AzureDevOpsClient()
        self.assertIn('[config_error]', str(context.exception))

    @patch('azure_client.urllib.request.urlopen')
    @patch.dict(os.environ, {
        'AZURE_DEVOPS_ORG_URL': 'https://dev.azure.com/test',
        'AZURE_DEVOPS_PROJECT': 'TestProject',
        'AZURE_DEVOPS_PAT': 'test-token'
    })
    def test_get_workitem(self, mock_urlopen):
        """Test getting a work item."""
        # Mock API response
        mock_response = MagicMock()
        mock_response.read.return_value = b'{"id": 123, "fields": {"System.Title": "Test"}}'
        mock_urlopen.return_value.__enter__.return_value = mock_response

        client = AzureDevOpsClient()
        result = client.get_workitem(123)

        self.assertEqual(result['id'], 123)
        self.assertEqual(result['fields']['System.Title'], 'Test')


if __name__ == '__main__':
    unittest.main()
```

Run tests:
```bash
python -m pytest tests/test_azure_client.py -v
```

### Integration Testing

Test the complete workflow:

```bash
# 1. Test environment setup
export AZURE_DEVOPS_ORG_URL="https://dev.azure.com/test-org"
export AZURE_DEVOPS_PROJECT="TestProject"
export AZURE_DEVOPS_PAT="test-token"

# 2. Test script execution
python scripts/azure_client.py get 12345

# 3. Test with Claude Code
# Start Claude Code and ask: "Show me work item 12345 from Azure DevOps"
```

### Debugging Skill Activation

If your skill doesn't activate:

**1. Check skill is detected:**
```bash
# List all available skills
ls ~/.claude/skills/
ls .claude/skills/
```

**2. Verify SKILL.md syntax:**
```bash
# Check for YAML syntax errors
python -c "import yaml; yaml.safe_load(open('.claude/skills/azure-devops-workitems/SKILL.md').read().split('---')[1])"
```

**3. Test description matching:**

Try increasingly specific prompts:
- ❌ "Show me my tasks" (too generic)
- ❌ "List work items" (missing context)
- ✅ "Show me Azure DevOps work items" (includes trigger phrase)
- ✅ "Query Azure DevOps for active bugs" (very specific)

**4. Enable debug logging:**

Add to your shell profile:
```bash
export CLAUDE_DEBUG=1
```

**5. Check allowed-tools:**

Ensure the skill has necessary tool permissions:
```yaml
allowed-tools:
  - Bash  # Required to execute scripts
  - Python  # If using Python scripts
```

---

## Common Patterns

### Pattern 1: REST API Integration

**Template for REST API clients:**

```python
import urllib.request
import json
import base64
import os

class RestAPIClient:
    def __init__(self):
        self.base_url = os.getenv("API_BASE_URL")
        self.api_key = os.getenv("API_KEY")

        if not self.base_url or not self.api_key:
            raise ValueError("[config_error]: Missing API credentials")

    def _make_request(self, endpoint, method="GET", data=None):
        url = f"{self.base_url}/{endpoint}"
        headers = {
            "Authorization": f"Bearer {self.api_key}",
            "Content-Type": "application/json"
        }

        body = json.dumps(data).encode() if data else None
        req = urllib.request.Request(url, data=body, headers=headers, method=method)

        try:
            with urllib.request.urlopen(req) as response:
                return json.loads(response.read().decode())
        except urllib.error.HTTPError as e:
            error_msg = e.read().decode()
            raise RuntimeError(f"[api_error]: {e.code} - {error_msg}")
```

### Pattern 2: GraphQL API Integration

**Template for GraphQL clients:**

```python
def query_graphql(query, variables=None):
    """Execute GraphQL query."""
    payload = {
        "query": query,
        "variables": variables or {}
    }

    return _make_request("graphql", method="POST", data=payload)

# Usage
query = """
query GetIssues($state: String!) {
    repository(owner: "owner", name: "repo") {
        issues(states: [$state], first: 10) {
            nodes {
                title
                state
                author { login }
            }
        }
    }
}
"""

result = query_graphql(query, {"state": "OPEN"})
```

### Pattern 3: Paginated Results

**Template for handling pagination:**

```python
def get_all_items(self, endpoint, page_size=100):
    """Fetch all items with pagination."""
    all_items = []
    skip = 0

    while True:
        response = self._make_request(
            endpoint,
            params={"$top": page_size, "$skip": skip}
        )

        items = response.get("value", [])
        all_items.extend(items)

        # Check if more pages exist
        if len(items) < page_size:
            break

        skip += page_size

    return all_items
```

### Pattern 4: Caching Responses

**Template for local caching:**

```python
import json
from pathlib import Path
import time

class CachedAPIClient:
    CACHE_FILE = ".api_cache.json"
    CACHE_TTL = 300  # 5 minutes

    def get_with_cache(self, cache_key, fetch_func):
        """Get data with local file cache."""
        cache = self._load_cache()

        # Check cache
        if cache_key in cache:
            cached_data, timestamp = cache[cache_key]
            if time.time() - timestamp < self.CACHE_TTL:
                logger.info(f"Cache hit: {cache_key}")
                return cached_data

        # Fetch fresh data
        logger.info(f"Cache miss: {cache_key}")
        data = fetch_func()

        # Update cache
        cache[cache_key] = (data, time.time())
        self._save_cache(cache)

        return data

    def _load_cache(self):
        if Path(self.CACHE_FILE).exists():
            with open(self.CACHE_FILE) as f:
                return json.load(f)
        return {}

    def _save_cache(self, cache):
        with open(self.CACHE_FILE, 'w') as f:
            json.dump(cache, f)
```

### Pattern 5: Batch Operations

**Template for batch processing:**

```python
def batch_create_items(self, items, batch_size=10):
    """Create items in batches to avoid rate limits."""
    results = []

    for i in range(0, len(items), batch_size):
        batch = items[i:i + batch_size]

        logger.info(f"Processing batch {i//batch_size + 1}/{len(items)//batch_size + 1}")

        for item in batch:
            try:
                result = self.create_item(item)
                results.append(result)
            except RuntimeError as e:
                logger.error(f"Failed to create item: {e}")
                results.append({"error": str(e)})

        # Rate limiting delay between batches
        if i + batch_size < len(items):
            time.sleep(1)

    return results
```

---

## Troubleshooting

### Issue: Skill Not Activating

**Symptoms**: Claude doesn't invoke the skill even when mentioning relevant terms.

**Solutions**:

1. **Improve description field**:
   ```yaml
   # Add more trigger phrases
   description: Access Azure DevOps work items, bugs, tasks, user stories...
   ```

2. **Use more specific prompts**:
   - ❌ "Show my tasks"
   - ✅ "Show my Azure DevOps tasks"

3. **Check skill location**:
   ```bash
   ls ~/.claude/skills/your-skill-name/
   ls .claude/skills/your-skill-name/
   ```

4. **Verify YAML syntax**:
   ```bash
   python -c "import yaml; yaml.safe_load(open('SKILL.md'))"
   ```

### Issue: Environment Variables Not Found

**Symptoms**: `[config_error]: Environment variable not set`

**Solutions**:

1. **Verify variables are set**:
   ```bash
   echo $API_KEY
   echo $API_URL
   ```

2. **Check .env file**:
   ```bash
   cat .env
   ```

3. **Reload shell**:
   ```bash
   source ~/.bashrc  # or ~/.zshrc
   ```

4. **Load .env in script**:
   ```python
   # Add to script
   from pathlib import Path

   env_file = Path(".env")
   if env_file.exists():
       for line in env_file.read_text().splitlines():
           if '=' in line and not line.startswith('#'):
               key, value = line.split('=', 1)
               os.environ.setdefault(key.strip(), value.strip())
   ```

### Issue: Authentication Failures

**Symptoms**: `[api_error]: 401 Unauthorized`

**Solutions**:

1. **Regenerate API token** with correct scopes
2. **Check token expiration**
3. **Verify token format** (no extra quotes, whitespace)
4. **Test token manually**:
   ```bash
   curl -H "Authorization: Bearer $API_KEY" https://api.example.com/test
   ```

### Issue: Rate Limiting Errors

**Symptoms**: `[api_error]: 429 Too Many Requests`

**Solutions**:

1. **Implement rate limiting**:
   ```python
   def _check_rate_limit(self):
       if self._request_count >= self.MAX_REQUESTS:
           time.sleep(60)
           self._request_count = 0
   ```

2. **Add exponential backoff**:
   ```python
   def retry_with_backoff(func, max_retries=3):
       for attempt in range(max_retries):
           try:
               return func()
           except RuntimeError as e:
               if "429" in str(e) and attempt < max_retries - 1:
                   delay = 2 ** attempt  # 1s, 2s, 4s
                   time.sleep(delay)
               else:
                   raise
   ```

3. **Batch operations**:
   ```python
   # Instead of N individual requests
   for item in items:
       api.get(item)

   # Make 1 batch request
   api.get_batch(items)
   ```

### Issue: Import Errors

**Symptoms**: `ModuleNotFoundError: No module named 'requests'`

**Solutions**:

1. **Use standard library only**:
   ```python
   # Replace requests
   import urllib.request

   # Replace httpx
   import urllib.request
   ```

2. **Document dependencies** in README:
   ```markdown
   ## Dependencies

   ```bash
   pip install requests
   ```
   ```

3. **Handle missing imports gracefully**:
   ```python
   try:
       import requests
   except ImportError:
       print("[import_error]: 'requests' not found. Install with: pip install requests")
       sys.exit(1)
   ```

---

## Additional Resources

### Official Documentation

- [Claude Code Skills Documentation](https://code.claude.com/docs/en/skills)
- [Creating Custom Skills Guide](https://support.claude.com/en/articles/12512198-how-to-create-custom-skills)
- [Using Skills in Claude](https://support.claude.com/en/articles/12512180-using-skills-in-claude)

### Example Implementations

- **Azure DevOps**: `.claude/skills/azure-devops-workitems/` (this guide's example)
- **GitHub Integration**: [BitBucket Server Skill](https://github.com/skempken/bitbucket-server)
- **Web Scraping**: [Firecrawl Skill Example](https://www.firecrawl.dev/blog/claude-code-skill)

### Community Resources

- [Claude Code Skills Repository](https://github.com/anthropics/skills)
- [Skill Structure Deep Dive](https://mikhail.io/2025/10/claude-code-skills/)
- [API Integration Guide](https://apidog.com/blog/claude-api-request-networking-skills/)

### API Documentation

When creating skills for specific services:

- **Azure DevOps**: [REST API Reference](https://learn.microsoft.com/en-us/rest/api/azure/devops/)
- **GitHub**: [REST API Reference](https://docs.github.com/en/rest)
- **JIRA**: [REST API Reference](https://developer.atlassian.com/cloud/jira/platform/rest/v3/)
- **GitLab**: [REST API Reference](https://docs.gitlab.com/ee/api/)

---

## Appendix: Complete File Checklist

Use this checklist when creating a new skill:

### Required Files

- [ ] `SKILL.md` with YAML frontmatter and instructions
  - [ ] `name` field (lowercase, hyphens only)
  - [ ] `description` field (comprehensive, 1024 chars)
  - [ ] `allowed-tools` list
  - [ ] Usage examples
  - [ ] Setup instructions

- [ ] `scripts/api_client.py` (or equivalent)
  - [ ] Environment variable validation
  - [ ] Error handling with tags
  - [ ] Rate limiting (if applicable)
  - [ ] CLI interface for testing
  - [ ] Type hints
  - [ ] Logging

### Recommended Files

- [ ] `README.md` with documentation
  - [ ] Installation instructions
  - [ ] Setup guide
  - [ ] Usage examples
  - [ ] Troubleshooting section

- [ ] `.env.example` template
  ```bash
  API_KEY=your-api-key-here
  API_URL=https://api.example.com
  ```

- [ ] `tests/test_api_client.py` unit tests

### Optional Files

- [ ] `references/api_docs.md` - API reference
- [ ] `references/examples.md` - Additional examples
- [ ] `scripts/helper_functions.sh` - Helper scripts
- [ ] `assets/template.json` - Config templates

---

## Summary

Creating a Claude Code skill involves:

1. **Planning**: Define purpose, identify components, design activation triggers
2. **Implementation**: Create SKILL.md, implement API client, configure environment
3. **Documentation**: Write comprehensive README and usage examples
4. **Testing**: Test script directly, test skill activation, debug issues
5. **Refinement**: Optimize description field, improve error handling, add logging

**Key success factors**:
- ✅ Comprehensive description field (use all 1,024 characters)
- ✅ Standard library dependencies (avoid external packages)
- ✅ Consistent error tagging pattern
- ✅ Rate limiting and retry logic
- ✅ Clear documentation and examples
- ✅ CLI interface for testing

Follow this guide and use the Azure DevOps skill as a reference implementation to create robust, reusable skills for Claude Code.

---

**Need help?** Open an issue at [anthropics/skills](https://github.com/anthropics/skills/issues) or refer to the [official documentation](https://code.claude.com/docs/en/skills).
