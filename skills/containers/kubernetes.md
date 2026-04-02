---
name: kubernetes-manifests
description: Generate Kubernetes manifests for deployment, services, ingress, and configmaps
parameters:
  - name: namespace
    description: Kubernetes namespace
    default: "default"
  - name: replicas
    description: Number of pod replicas
    default: "3"
  - name: port
    description: Container port to expose
    default: "8080"
---
Generate Kubernetes manifests for {{namespace}} namespace:
## Deployment
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: {{app_name}}
  namespace: {{namespace}}
spec:
  replicas: {{replicas}}
  selector:
    matchLabels:
      app: {{app_name}}
  template:
    metadata:
      labels:
        app: {{app_name}}
    spec:
      containers:
      - name: {{app_name}}
        image: {{image}}
        ports:
        - containerPort: {{port}}
        resources:
          limits:
            cpu: "500m"
            memory: "512Mi"
          requests:
            cpu: "200m"
            memory: "256Mi"
```
## Service
```yaml
apiVersion: v1
kind: Service
metadata:
  name: {{app_name}}-svc
  namespace: {{namespace}}
spec:
  selector:
    app: {{app_name}}
  ports:
  - port: 80
    targetPort: {{port}}
  type: ClusterIP
```
## Ingress
```yaml
apiVersion: networking.k8s.io/v1
kind: Ingress
metadata:
  name: {{app_name}}-ingress
  namespace: {{namespace}}
spec:
  rules:
  - host: {{domain}}
    http:
      paths:
      - path: /
        pathType: Prefix
        backend:
          service:
            name: {{app_name}}-svc
            port:
              number: 80
```
## ConfigMap & Secrets
- Environment variables management
- Secret rotation procedures
- External secrets integration (AWS Secrets Manager, HashiCorp Vault)

## Additional Resources
- HorizontalPodAutoscaler for auto-scaling
- NetworkPolicy for pod communication
- ResourceQuota for namespace limits
-PodDisruptionBudget for high availability

## Deployment Strategy
- Rolling update (default)
- Blue-green deployment
- Canary releases with Ingress percentage routing
