---
name: cicd-pipeline
description: Generate CI/CD pipeline configuration for GitHub Actions, GitLab CI, or similar platforms
parameters:
  - name: platform
    description: CI/CD platform (github-actions, gitlab-ci, jenkins, CircleCI)
    default: "github-actions"
  - name: language
    description: Programming language (nodejs, ruby, python, go, java)
    required: true
  - name: test_types
    description: Types of tests to run (unit, integration, e2e, security)
    default: "unit,integration"
---
Generate CI/CD pipeline for {{platform}}:
## Pipeline Stages
- Build/Compile
- Test (units, integration, e2e, security scans)
- Security scanning (SAST, SCA, secret detection)
- Build container images
- Deploy to environments (dev, staging, production)

## {{platform}} Configuration
{{#if (eq platform "github-actions")}}
```yaml
name: CI/CD Pipeline
on: [push, pull_request]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Setup {{language}}
        uses: actions/setup-node@v4
      - name: Install dependencies
        run: npm ci
      - name: Run tests
        run: npm test
      - name: Security scan
        run: npm audit
```
{{/if}}
{{#if (eq platform "gitlab-ci")}}
```yaml
stages:
  - build
  - test
  - deploy
build:
  stage: build
  script:
    - npm ci
test:
  stage: test
  script:
    - npm test
deploy:
  stage: deploy
  script:
    - npm run deploy
```
{{/if}}

## Required Integrations
- Static analysis (ESLint, RuboCops, linters)
- Unit testing (Jest, RSpec, Pytest)
- Integration testing
- E2E testing (Cypress, Playwright)
- Security scanning (OWASP ZAP, npm audit, bundler-audit)
- Container scanning (Trivy, Clair)
- Artifact storage

## Environment Strategy
- Development: Auto-deploy on feature branches
- Staging: Auto-deploy on main branch
- Production: Manual approval required
- Rollback procedures documented

## Notifications
- Slack/Teams notifications on build success/failure
- Email alerts for production deployments
- GitHub/PR status checks
