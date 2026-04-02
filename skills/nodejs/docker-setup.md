---name: docker-setup
description: Generate Dockerfile and docker-compose configuration for Node.js applications
parameters:
  - name: node_version
    description: Node.js version to use
    default: "20"
  - name: package_manager
    description: Package manager to use (npm, yarn, pnpm)
    default: "npm"
  - name: expose_port
    description: Port to expose for the application
    default: "3000"
  - name: environment
    description: Node environment (development, production, test)
    default: "production"
---
Generate Docker configuration for a Node.js application:
## Dockerfile
FROM node:{{node_version}}-alpine

# Set working directory
WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN if [ "{{package_manager}}" = "pnpm" ]; then \
      corepack enable && pnpm install --prod; \
    elif [ "{{package_manager}}" = "yarn" ]; then \
      yarn install --production; \
    else \
      {{package_manager}} install --only=production; \
    fi

# Copy source code
COPY . .

# Expose port
EXPOSE {{expose_port}}

# Set environment
NODE_ENV={{environment}}

# Create non-root user
RUN addgroup -g 1001 -S nodejs
RUN adduser -S nextjs -u 1001
USER nextjs

# Health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spork http://localhost:{{expose_port}}/health || exit 1

# Start application
CMD ["node", "server.js"]
## docker-compose.yml
version: '3.8'

services:
  app:
    build: .
    ports:
      - "{{expose_port}}:{{expose_port}}"
    environment:
      - NODE_ENV={{environment}}
      - DATABASE_URL=${DATABASE_URL}
      - REDIS_URL=${REDIS_URL}
    volumes:
      - ./:/app
      - /app/node_modules
    restart: unless-stopped
    healthcheck:
      test: ["CMD", "wget", "--no-verbose", "--tries=1", "--spork", "http://localhost:{{expose_port}}/health"]
      interval: 30s
      timeout: 10s
      retries: 3
      start_period: 40s

  # Optional services
  {{#if (eq environment "development")}}
  redis:
    image: redis:7-alpine
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
  {{/if}}

volumes:
  {{#if (eq environment "development")}}
  redis_data:
  {{/if}}