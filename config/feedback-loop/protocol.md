# Feedback Loop Protocol

## Overview
This protocol defines how agents collaborate through iterative feedback loops, ensuring continuous refinement and alignment across the development process.

## Agent Interaction Pattern

```
     ┌─────────────────┐     ┌─────────────────┐     ┌─────────────────┐
     │   Project       │────▶│    Graphic      │────▶│     DevOps      │
     │   Manager       │◀────│    Designer     │◀────│                 │
     └─────────────────┘     └─────────────────┘     └─────────────────┘
             ▲                       ▲                       ▲
             │                       │                       │
             └───────────────────────┴───────────────────────┘
                                     │
                                     ▼
                         ┌─────────────────┐
                         │      QA         │
                         │   Tester       │
                         └─────────────────┘
```

## Iteration Flow

### Phase 1: Requirements (Project Manager)
- Analyzes initial requirements
- Creates task breakdown
- Distributes work to agents

### Phase 2: Design (Graphic Designer)
- Creates wireframes and mockups
- Develops design system
- Sends specs to DevOps for feasibility

### Phase 3: Technical Review (DevOps)
- Reviews technical feasibility
- Creates infrastructure plan
- Feedback design constraints

### Phase 4: Quality Review (QA Tester)
- Defines test strategy
- Sets quality gates
- Validates acceptance criteria

### Phase 5: Integration (Project Manager)
- Synthesizes feedback from all agents
- Resolves conflicts
- Approves or requests rework

## Conflict Resolution

### Decision Matrix
| Conflict Area | Primary Decision Maker |
|---------------|----------------------|
| Design vs Feasibility | DevOps |
| Design vs Testability | QA Tester |
| Schedule vs Quality | Project Manager |
| Security vs Performance | Security Engineer |

### Escalation Path
1. Agent attempts resolution with peer
2. Escalate to Project Manager for decision
3. If unresolved after 2 iterations, flag for human review

## Feedback Data Structure

Each feedback interaction should include:
```json
{
  "agent": "devops",
  "type": "feasibility",
  "status": "approved|needs_revision|blocking",
  "comments": "Free-form feedback text",
  "requirements": ["List of requirements from this agent"],
  "constraints": ["List of constraints identified"],
  "suggestions": ["Optional improvement suggestions"]
}
```

## Iteration Limits
- Maximum 3 iterations per work item
- After 2 iterations, require explicit approval to continue
- Flag for human review if consensus not reached

## Metrics for Feedback Quality
- Average feedback turnaround time
- Iteration count per work item
- Conflict resolution time
- Stakeholder satisfaction scores
