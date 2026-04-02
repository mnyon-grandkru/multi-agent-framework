# Agent Audit Logging Configuration

## Logged Events

### Agent Decisions
- Skill loaded and executed
- Tool invocations with parameters
- Agent handoff decisions
- Feedback provided to other agents

### File Changes
- Files created, modified, or deleted
- Commit messages and rationale
- Code review decisions

### Configuration Changes
- Skill parameter overrides
- Agent tool permission changes
- Environment configuration updates

## Log Entry Format
```json
{
  "timestamp": "ISO8601 timestamp",
  "agent": "agent-name",
  "event_type": "decision|action|handoff",
  "event_details": {
    "skill": "skill-name",
    "action": "description",
    "parameters": {},
    "rationale": "Why this decision was made"
  },
  "context": {
    "project": "project-name",
    "session_id": "unique-session-id"
  }
}
```

## Retention Policy
- Agent logs: 90 days
- Audit logs: 365 days
- Compliance logs: 7 years

## Access Control
- Admin: Full access to all logs
- Project Manager: Project-specific logs only
- Read-only: Access to own actions only

## Search Capabilities
- Filter by agent name
- Filter by event type
- Filter by date range
- Filter by project
- Full-text search in event details
