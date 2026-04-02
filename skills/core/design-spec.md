---name: design-spec
description: Create technical design specifications
parameters:
  - name: detail_level
    description: Level of detail required (outline, detailed, comprehensive)
    default: "detailed"
  - name: audience
    description: Target audience for the spec (technical, stakeholder, mixed)
    default: "technical"
---
Create a design specification for the following requirements:
## Architecture Overview
- High-level system architecture (monolith, microservices, serverless, etc.)
- Key components and their interactions/responsibilities
- Data flow diagrams showing information movement
- Technology stack justification and alternatives considered
- Deployment architecture and environment considerations

## Component Specifications
{{#if (eq detail_level "detailed")}}
- Individual component responsibilities and interfaces
- API contracts (request/response formats, error codes)
- Data models and schemas with relationships
- State management approaches
- External service integrations
{{/if}}
{{#if (eq detail_level "comprehensive")}}
- Sequence diagrams for key user interactions and system processes
- Error handling and fault tolerance strategies
- Performance considerations and optimization approaches
- Security implementation details
- Scalability and elasticity mechanisms
- Monitoring and observability approaches
{{/if}}

## Technology Choices
- Programming languages, frameworks, and libraries
- Databases and storage solutions
- Infrastructure and deployment technologies
- Third-party services and APIs
- Development and testing tools
- Justification for each choice with pros/cons analysis

## Implementation Approach
- Recommended development phases or milestones
- Risk mitigation strategies and contingency plans
- Testing strategy (unit, integration, end-to-end, performance)
- Quality assurance processes and standards
- Deployment and release management approach
- Rollback and disaster recovery procedures

## Compliance & Standards
- Relevant industry standards and regulations
- Accessibility requirements (WCAG 2.1 AA)
- Security standards and best practices
- Coding standards and style guides
- Documentation requirements

## Open Questions & Assumptions
- List any unresolved questions or dependencies
- Document assumptions made during design process
- Identify areas requiring further investigation or prototyping
- Note constraints that limit design options

Format output appropriately for {{audience}} audience.
Use clear headings, bullet points, and diagrams where helpful.
Include visual mockups or wireframes if available from design agents.