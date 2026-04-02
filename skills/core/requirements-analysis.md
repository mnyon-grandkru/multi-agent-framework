---name: requirements-analysis
description: Analyze and clarify project requirements
parameters:
  - name: project_type
    description: Type of application (web, mobile, desktop, backend)
    required: true
  - name: complexity
    description: Project complexity level (simple, medium, complex)
    default: "medium"
  - name: stakeholder_involvement
    description: Level of stakeholder involvement required (low, medium, high)
    default: "medium"
---
Analyze the following requirements for a {{project_type}} application:
## Functional Requirements
- List core features and user stories
- Define user roles and permissions
- Identify key user journeys
- Specify input/output requirements for each feature

## Non-Functional Requirements
- Performance expectations (response time, throughput)
- Scalability needs (user concurrency, data growth)
- Security considerations (authentication, authorization, data protection)
- Compliance requirements (GDPR, HIPAA, SOC2, industry-specific)
- Availability and reliability targets (uptime SLA, disaster recovery)
- Maintainability and extensibility needs

## Technical Constraints
- Target platforms and devices
- Integration requirements (third-party services, APIs, legacy systems)
- Technology preferences/restrictions
- Deployment environment (on-premises, cloud, hybrid)
- Budget and resource limitations
- Timeline and milestone constraints

## Process Requirements
- Development methodology preferences (Agile, Waterfall, Hybrid)
- Review and approval processes
- Documentation standards
- Quality assurance and testing requirements
- Deployment and release management processes

Provide clarified requirements in structured format suitable for implementation planning.
Include open questions or ambiguities that need resolution.
Prioritize requirements using MoSCoW method (Must have, Should have, Could have, Won't have).