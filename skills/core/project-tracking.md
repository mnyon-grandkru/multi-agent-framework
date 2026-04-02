---name: project-tracking
description: Create, update, and manage project tracking items in Jira, Notion, or GitHub Issues
parameters:
  - name: tool
    description: Project tracking tool to use (jira, notion, github)
    required: true
    enum: ["jira", "notion", "github"]
  - name: action
    description: Action to perform
    required: true
    enum: ["create", "update", "get", "search", "list", "comment"]
  - name: item_type
    description: Type of item to create/update (issue, task, story, bug, epic, page, database)
    default: "task"
  - name: project_context
    description: Project context (project key for Jira, parent page ID for Notion, repo for GitHub)
    description: "Required for create/update actions"
---
Create, update, or manage project tracking items using {{tool}}:
## Available Actions
- **create**: Create a new item
- **update**: Update an existing item
- **get**: Retrieve details of an item
- **search**: Search for items (Jira/Notion) or list with filters (GitHub)
- **list**: List items (GitHub only)
- **comment**: Add a comment to an item

## Tool-Specific Usage
{{#if (eq tool "jira")}}
### Jira Usage
- For create/update: Provide project_key in project_context
- Issue types: Task, Story, Bug, Epic, Sub-task
- Use search with JQL queries
- Add comments to existing issues
{{/elseif (eq tool "notion")}}
### Notion Usage
- For create/update: Provide parent_page_id in project_context
- Can create pages or databases
- Search by title/content
- Update page properties and content
{{/elseif (eq tool "github")}}
### GitHub Usage
- For create/update: Provide owner/repo in project_context format "owner/repo"
- Issue actions: create, update, list, comment
- List issues with filters (state, labels, assignee)
- Add comments to issues
{{/if}}

## Common Parameters
Depending on action and tool, you may need to provide:
- Title/summary
- Description/body/content
- Assignee information
- Labels/tags
- Priority/status
- Due dates
- Custom fields/properties

The skill will format requests appropriately for each tool's API.