---name: generate-rails-api
description: Generate REST API endpoints for Ruby on Rails applications
extends: ../core/generate-api-base.md
parameters:
  - name: resource
    description: Resource name for the API endpoint (e.g., users, products)
    required: true
  - name: version
    description: API version namespace
    default: "v1"
  - name: concerns
    description: Additional concerns to include
    default: "authentication,pagination"
  - name: orm
    description: ORM to use (active_record, mongoid)
    default: "active_record"
  - name: serializer
    description: Serializer to use (active_model_serializers, blueprinter)
    default: "active_model_serializers"
---
Generate a REST API for the {{resource}} resource using Ruby on Rails:
## Routes
- namespace :api do
  - namespace :v{{version}} do
    - resources :{{resource}}
  - end
- end

## Implementation Requirements
- Controller in app/controllers/api/v{{version}}/{{resource}}_controller.rb
- Strong parameters for mass assignment protection
- Response formatting (JSON API compliant)
- Pagination implementation (kaminari/will_paginate)
- Authentication concerns (devise/jwt)
- Serialization ({{serializer}})
- Versioning strategy documentation
- Test suite (request specs + factory_bot)
- Documentation with Swagger/OpenAPI (rswag)

## File Structure
- app/controllers/api/v{{version}}/{{resource}}_controller.rb
- app/models/{{resource}}.rb
- spec/requests/api/v{{version}}/{{resource}}_spec.rb
- spec/factories/{{resource}}_rb
- app/serializers/{{resource}}_serializer.rb (if using active_model_serializers)
- config/initializers/{{resource}}_version.rb (if custom versioning needed)

## Database Considerations
- Migration for {{resource}} table (using {{orm}})
- Indexing strategy for query performance
- Relationship associations (has_many, belongs_to, etc.)
- Validation rules and callbacks
- Seed data for development/testing
- Counter caches where appropriate

## Security Implementation
- Strong parameters to prevent mass assignment
- Authentication mechanisms (devise_token_auth, devise-jwt)
- Authorization (pundit, cancananc)
- Input validation and sanitization
- Protection against common vulnerabilities (SQLi, XSS, CSRF)
- Rate limiting (rack-attack)
- Secure headers (secure_headers gem)

## Testing Strategy
- Request specs for API endpoints
- Model validations and associations
- Factory bot factories for test data
- Integration tests with database
- Mock external services where applicable
- Test both success and error scenarios
- Performance benchmarks for critical endpoints

## Deployment Considerations
- Environment configuration (development, staging, production)
- Database connection pooling
- Asset pipeline configuration
- Background job processing (sidekiq, delayed_job)
- Caching strategy (Redis, Memcached)
- Load balancing and horizontal scaling readiness
- Health check endpoints
- Precompilation of assets for production