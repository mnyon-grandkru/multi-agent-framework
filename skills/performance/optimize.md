---
name: performance-optimize
description: Profile application performance, identify bottlenecks, and optimize for speed and scalability
parameters:
  - name: focus_area
    description: Primary focus of optimization (frontend, backend, database, infrastructure)
    default: "backend"
  - name: metrics_target
    description: Target metrics to optimize (latency, throughput, resource usage)
    default: "latency"
---
Analyze and optimize performance for {{focus_area}}:
## Profiling & Analysis
- Identify performance bottlenecks through profiling
- Analyze request latency and throughput
- Review resource utilization (CPU, memory, I/O, network)
- Check for N+1 queries, memory leaks, unnecessary re-renders

## Common Optimizations
{{#if (eq focus_area "frontend")}}
- Code splitting and lazy loading
- Image optimization and lazy loading
- Minimizing bundle size
- Caching strategies (service workers, CDN)
- Reducing render cycles (React.memo, virtual scrolling)
{{/if}}
{{#if (eq focus_area "backend")}}
- Algorithm optimization
- Caching implementation (Redis, in-memory)
- Async processing for long-running tasks
- Connection pooling
- Batch processing for bulk operations
{{/if}}
{{#if (eq focus_area "database")}}
- Query optimization (EXPLAIN analysis)
- Index creation for slow queries
- Query caching
- Connection pool tuning
- Read replicas for scaling reads
{{/if}}
{{#if (eq focus_area "infrastructure")}}
- CDN configuration
- Reverse proxy optimization
- Load balancer configuration
- Auto-scaling triggers
- Resource right-sizing
{{/if}}

## Metrics to Target
{{metrics_target}}:
- Response time < 200ms for API calls
- First Contentful Paint < 1.5s
- Time to Interactive < 3.5s
- 99th percentile latency targets
- Uptime SLA > 99.9%

## Deliverables
- Identified bottlenecks with severity ratings
- Optimization recommendations with effort estimates
- Implementation steps
- Performance benchmarks (before/after)
