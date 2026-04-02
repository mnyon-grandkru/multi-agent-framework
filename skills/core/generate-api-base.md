---name: generate-api-base
description: Base template for generating API endpoints
parameters:
  - name: resource
    description: Resource name for the API endpoint
    required: true
  - name: methods
    description: HTTP methods to implement
    default: "GET,POST,PUT,DELETE"
  - name: version
    description: API version
    default: "v1"
---
Generate a REST API for the {{resource}} resource:
## API Endpoints
Base path: /api/{{version}}/{{resource}}

{{#each methods}}
- {{this}}: /api/{{version}}/{{resource}}
{{#if (or (eq this "POST") (eq this "PUT") (eq this "PATCH") (eq this "DELETE"))}}
  - {{this}}: /api/{{version}}/{{resource}}/{{id}}
{{/if}}
{{/each}}

## Common Requirements
- Proper HTTP status codes for all responses
- Consistent error response format
- Input validation and sanitization
- Authentication and authorization checks
- Logging of requests and responses
- Rate limiting where appropriate
- CORS configuration
- API documentation (OpenAPI/Swagger)

## Implementation Guidelines
- Follow RESTful principles and conventions
- Use appropriate HTTP verbs for operations
- Implement idempotent methods correctly
- Handle edge cases and error conditions
- Ensure proper resource representation
- Maintain backward compatibility where possible
- Consider pagination for list endpoints
- Implement filtering, sorting, and searching capabilities