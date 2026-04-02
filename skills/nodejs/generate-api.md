---name: generate-nodejs-api
description: Generate REST API endpoints for Node.js/Express applications
extends: ../core/generate-api-base.md
parameters:
  - name: resource
    description: Resource name for the API endpoint (e.g., users, products)
    required: true
  - name: methods
    description: HTTP methods to implement
    default: "GET,POST,PUT,DELETE"
  - name: middleware
    description: Additional middleware to include (cors, helmet, etc.)
    default: "cors,helmet"
  - name: orm
    description: ORM/query builder to use
    default: "prisma"
  - name: validation
    description: Validation library to use
    default: "zod"
  - name: version
    description: API version prefix
    default: "v1"
---
Generate a REST API for the {{resource}} resource using Node.js and Express:
## API Structure
- Base path: /api/{{version}}/{{resource}}
- Versioned under /api/{{version}}/

## Routes
{{#each methods}}
- {{this}}: /api/{{version}}/{{resource}}
{{#if (or (eq this "POST") (eq this "PUT") (eq this "PATCH"))}}
  - {{this}}: /api/{{version}}/{{resource}}/{{id}} (for individual resources)
{{/if}}
{{/each}}

## Implementation Requirements
- Express router setup in src/routes/{{resource}}.js
- Controller functions with async/await error handling
- Input validation using {{validation}} schemas
- Database integration using {{orm}} (models, queries, relationships)
- Authentication and authorization middleware integration
- Error handling middleware with proper HTTP status codes
- Logging of requests and errors
- API documentation with OpenAPI/Swagger annotations
- Unit tests for each endpoint and validation logic
{{#if (contains methods "POST") or (contains methods "PUT") or (contains methods "PATCH")}}
- Request body validation and sanitization
{{/if}}
{{#if (contains methods "DELETE")}}
- Soft delete vs hard delete consideration
{{/if}}

## File Structure
- src/routes/{{resource}}.js
- src/controllers/{{resource}}Controller.js
- src/models/{{resource}}Model.js ({{orm}} specific)
- src/middleware/{{resource}}Validation.js
- src/utils/{{resource}}Helpers.js
- tests/{{resource}}.test.js
- docs/{{resource}}-api.md

## Database Considerations
- Table/collection design for {{resource}}
- Indexing strategy for query performance
- Relationship mapping (if applicable)
- Migration scripts for schema changes
- Seed data for development/testing

## Security Implementation
- Input validation to prevent injection attacks
- Authentication checks (JWT, session-based, etc.)
- Authorization middleware (role-based, attribute-based)
- Rate limiting considerations
- CORS configuration
- Helmet.js or equivalent security headers

## Testing Strategy
- Unit tests for controllers and validation
- Integration tests for database interactions
- Mock external services where applicable
- Test both success and error scenarios
- Performance benchmarks for critical endpoints

## Deployment Considerations
- Environment configuration (development, staging, production)
- Database connection pooling
- Caching strategy (Redis, Memcached) if applicable
- Load balancing and horizontal scaling readiness
- Health check endpoints