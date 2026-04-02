---name: task-breakdown
description: Break down work into manageable tasks
parameters:
  - name: methodology
    description: Project management approach (agile, waterfall, kanban)
    default: "agile"
  - name: timeboxing
    description: Whether to use timeboxing for tasks
    default: true
  - name: estimation_unit
    description: Unit for estimation (hours, days, story points)
    default: "hours"
---
Break down the following work into actionable tasks using {{methodology}} methodology:
{{#if timeboxing}}
Include time estimates for each task in {{estimation_unit}}.
{{/if}}

For each task, provide:
1. Clear title and description
2. Acceptance criteria (Definition of Done)
3. Dependencies on other tasks (blocked by, blocks)
4. Estimated effort (if timeboxing enabled)
5. Priority level (high/medium/low) using MoSCoW method
6. Required skills or expertise
7. Risks or assumptions associated with the task

Output as a structured task list suitable for sprint planning or backlog grooming.
Consider task granularity - aim for tasks that can be completed in 1-3 days by a single person.
Identify opportunities for parallel work where tasks are independent.