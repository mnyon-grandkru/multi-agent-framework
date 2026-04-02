---
name: observability-setup
description: Set up logging, monitoring, and alerting infrastructure for applications
parameters:
  - name: stack
    description: Technology stack for logging (elk, loki, cloudwatch, datadog)
    default: "elk"
  - name: metrics_enabled
    description: Enable application metrics collection
    default: true
  - name: tracing_enabled
    description: Enable distributed tracing
    default: false
---
Set up observability infrastructure using {{stack}}:
## Logging Stack
{{#if (eq stack "elk")}}
- Elasticsearch: Log storage and search
- Logstash/Kibana: Log processing and visualization
- Beats (Filebeat, Metricbeat): Log collection
{{/if}}
{{#if (eq stack "loki")}}
- Loki: Horizontally-scalable log aggregation
- Promtail: Log collection agent
- Grafana: Log visualization
{{/if}}
{{#if (eq stack "cloudwatch")}}
- CloudWatch Logs: Log storage
- CloudWatch Insights: Log analytics
- CloudWatch Agent: Infrastructure metrics
{{/if}}

## Key Components

### Structured Logging
- JSON formatted logs
- Include: timestamp, level, message, request_id, user_id
- Log levels: DEBUG, INFO, WARN, ERROR, FATAL
- Avoid logging sensitive data (PII, secrets)

### Metrics Collection
{{#if metrics_enabled}}
- Custom application metrics (counters, gauges, histograms)
- Infrastructure metrics (CPU, memory, disk, network)
- Business metrics (user signups, transactions)
- Prometheus format compatible
{{/if}}

### Distributed Tracing
{{#if tracing_enabled}}
- Trace ID propagation across services
- Span data for request flow
- Integration with Jaeger, Zipkin, or Datadog
{{/if}}

## Alerting Rules
- Error rate threshold (e.g., > 5% in 5 minutes)
- Latency P99 threshold (e.g., > 2 seconds)
- Memory/CPU utilization (e.g., > 80%)
- HTTP 5xx rate (e.g., > 1% in 5 minutes)
- Custom business metric alerts

## Dashboards
- Service health overview
- Request latency percentiles
- Error rate by endpoint
- Resource utilization
- Business KPI tracking

## Incident Response
- On-call rotation setup
- Alert routing (PagingDuty, OpsGenie)
- Escalation procedures
- Runbook links for each alert type

## Deliverables
- Log aggregation setup
- Dashboard templates
- Alert rule configurations
- Documentation for querying logs
