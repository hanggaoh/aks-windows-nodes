# Deploying Windows Workloads

This section covers deploying a sample Windows application to your AKS cluster.

Once you have a Windows node pool, you can deploy your Windows-based applications. This example shows how to deploy a simple ASP.NET web application.

## Sample Deployment YAML

Create a file named `sample-deployment.yaml` with the following content:

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: aspnet-sample
spec:
  replicas: 1
  selector:
    matchLabels:
      app: aspnet-sample
  template:
    metadata:
      labels:
        app: aspnet-sample
    spec:
      containers:
      - image: mcr.microsoft.com/dotnet/framework/samples:aspnetapp
        name: aspnet-sample
      nodeSelector:
        "kubernetes.io/os": windows
```

**Key Points:**

*   **`nodeSelector`:** The `nodeSelector` is crucial. It tells Kubernetes to schedule this pod only on nodes with the label `kubernetes.io/os: windows`.

## Deploying the Application

Use `kubectl apply` to deploy the application:

```bash
kubectl apply -f sample-deployment.yaml
```

## Verifying the Deployment

You can check the status of your deployment by running:

```bash
kubectl get pods -o wide
```

You should see your `aspnet-sample` pod running on a Windows node.

