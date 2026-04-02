# Multi-Agent Framework for Software Development

This repository contains a multi-agent framework designed to enhance software development workflows through specialized AI agents working in coordinated feedback loops.

## Framework Overview

The framework consists of three core agents that collaborate through iterative feedback loops:

1. **Project Manager** - Orchestrates project workflow, requirements gathering, and team coordination
2. **DevOps** - Handles infrastructure, deployment, CI/CD, and system reliability
3. **Graphic Designer** - Creates visual designs, UI/UX concepts, and design systems

## Directory Structure

```
├── agents/                 # Specialized agent configurations
│   ├── project-manager.json
│   ├── devops.json
│   └── graphic-designer.json
├── skills/                 # Reusable skill templates
│   ├── core/               # Application-agnostic skills
│   ├── nodejs/             # Node.js specific skills
│   └── rails/              # Rails specific skills
├── workflows/              # Example workflow scripts
└── plugins/                # External tool integrations (to be implemented)
```

## Getting Started

### Prerequisites

- OpenCode CLI installed and configured
- Access to Anthropic Claude models (Sonnet 4.5 and Opus 4.5 recommended)

### Usage

#### Running Individual Agents

```bash
# Project Manager analyzing requirements
opencode agent project-manager "Break down requirements for a user authentication system"

# Graphic Designer creating UI mockups
opencode agent graphic-designer "Create wireframes for login and registration pages"

# DevOps reviewing infrastructure needs
opencode agent devops "Plan CI/CD pipeline for Node.js/Express application"
```

#### Using Skills

```bash
# Analyze requirements
opencode run --skill requirements-analysis \
  --param project_type=web \
  --param complexity=medium \
  "Build an e-commerce platform with product catalog, shopping cart, and payment processing"

# Break down work into tasks
opencode run --skill task-breakdown \
  --param methodology=agile \
  --param timeboxing=true \
  "Implement REST API for user management with registration, login, and profile endpoints"

# Create technical design specification
opencode run --skill design-spec \
  --param detail_level=detailed \
  --param audience=technical \
  "Design a real-time chat application with WebSocket connections"
```

#### Running Workflows

```bash
# Execute feature development workflow
./workflows/feature-development.sh
```

## Extending the Framework

### Adding New Skills

1. Create skill files in the appropriate directory:
   - `skills/core/` for application-agnostic skills
   - `skills/nodejs/` for Node.js specific skills
   - `skills/rails/` for Rails specific skills

2. Use YAML frontmatter with `name` and `description` fields
3. Define parameters using the parameters array
4. Write the skill template using Handlebars syntax

### Adding New Agents

1. Create agent JSON files in the `agents/` directory
2. Include required fields: `name`, `description`, `model`, `systemPrompt`, `tools`, `temperature`, `maxTokens`
3. Configure appropriate tool permissions based on agent responsibilities
4. Select models based on the complexity of tasks the agent will handle

## Design Principles

### Application Agnostic Core Skills
Core skills are designed to work across different application types and architectures, with parameters to customize behavior.

### Technology-Specific Extensions
Specialized skills inherit from base skills and add technology-specific implementations.

### Iterative Feedback Loops
Agents work in continuous feedback loops to refine work based on mutual input and constraints.

### Separation of Concerns
Each agent has clearly defined responsibilities to prevent overlap and ensure focused expertise.

## Future Enhancements

- Add QA/Test Engineer and Security Engineer agents
- Implement plugin architecture for external tool integration
- Add monitoring and observability capabilities
- Create skill registry and discovery mechanism
- Implement versioning system for skills and agents
- Add conflict resolution and escalation procedures