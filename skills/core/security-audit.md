---name: security-audit
description: Perform security audit and vulnerability assessment
parameters:
  - name: standard
    description: Security standard to follow (owasp, cis, nist, iso27001)
    default: "owasp"
  - name: depth
    description: Audit depth (basic, standard, comprehensive)
    default: "standard"
---
Perform a security audit for the following application:
## Scope Definition
- Identify application boundaries and components
- List external dependencies and integrations
- Define data flows and trust boundaries
- Specify assets requiring protection
- Outline threat actors and attack vectors

## Vulnerability Assessment
{{#if (eq standard "owasp")}}
- Check for OWASP Top 10 vulnerabilities:
  * A01:2021 - Broken Access Control
  * A02:2021 - Cryptographic Failures
  * A03:2021 - Injection
  * A04:2021 - Insecure Design
  * A05:2021 - Security Misconfiguration
  * A06:2021 - Vulnerable and Outdated Components
  * A07:2021 - Identification and Authentication Failures
  * A08:2021 - Software and Data Integrity Failures
  * A09:2021 - Security Logging and Monitoring Failures
  * A10:2021 - Server-Side Request Forgery
{{/if}}
{{#if (eq standard "cis")}}
- Follow CIS Benchmarks for:
  * Operating system configurations
  * Web server and application server configurations
  * Database configurations
  * Network device configurations
  * Cloud provider configurations
{{/if}}

## Security Controls Review
- Authentication and authorization mechanisms
- Session management and cookie security
- Input validation and output encoding
- Cryptographic implementations (algorithms, key management)
- Secure communication protocols (TLS/SSL versions, cipher suites)
- Logging and monitoring capabilities
- Incident response and recovery procedures
- Backup and disaster recovery plans
- Security awareness and training programs

## Code-Level Analysis (if applicable)
- Static application security testing (SAST) findings
- Dependency vulnerability scanning
- Container image scanning
- Infrastructure as code security review
- Secrets and credential exposure checks

## Configuration Review
- Server and application configuration files
- Database security settings
- Network security configurations (firewalls, IDS/IPS)
- Cloud security groups and access controls
- SSL/TLS configuration and certificate management

## Compliance Verification
- Check against {{standard}} requirements
- Identify gaps and non-compliance issues
- Assess remediation effort and priority
- Document evidence of compliance where applicable
- Provide roadmap for achieving full compliance

## Risk Assessment
- Identify and prioritize security risks
- Assess likelihood and impact of each risk
- Recommend mitigation strategies and controls
- Calculate risk scores using CVSS or similar methodology
- Provide executive summary of risk landscape

## Deliverables
- Executive summary for leadership
- Technical report for development and operations teams
- Remediation checklist with prioritized actions
- Evidence of testing and validation
- References to relevant standards and best practices