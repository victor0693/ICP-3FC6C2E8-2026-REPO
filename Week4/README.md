# Week 4 — Kubernetes Deployment

## Objective
Deploy the Task Tracker API (built and published in Week 3) onto a
Kubernetes cluster with multiple replicas, health checks, and
self-healing, using Minikube as a local cluster.

## What Was Built
- `k8s/deployment.yaml` — runs 2 replicas of the Task Tracker image,
  with liveness and readiness probes hitting `/health`
- `k8s/service.yaml` — a NodePort Service giving the app a stable,
  routable address regardless of which Pods are currently running

## Prerequisites
- Docker installed and running
- `kubectl` and `minikube` installed
- A running Minikube cluster: `minikube start --driver=docker`

## How to Deploy
```bash
cd Week4/k8s
kubectl apply -f deployment.yaml
kubectl apply -f service.yaml
```

## How to Verify
```bash
kubectl get pods          # should show 2/2 Running
kubectl get deployments   # should show 2/2 Ready
kubectl get services      # should list task-tracker-service
```

## How to Access the App Locally
```bash
minikube service task-tracker-service --url
```
Keep that terminal open (it creates a tunnel), then in a second
terminal:
```bash
curl <printed-url>/health
```

## Self-Healing Demonstration
```bash
kubectl get pods
kubectl delete pod <any-pod-name-from-above>
kubectl get pods
```
A replacement Pod is created automatically, keeping the Deployment at
its desired replica count — no manual intervention required.

## Why This Matters
The Deployment describes a *desired state* ("always keep 2 healthy
copies running"), and Kubernetes continuously works to maintain that
state on its own. This is the core principle behind self-healing,
production-grade infrastructure.

## Troubleshooting
| Issue | Cause | Fix |
|---|---|---|
| Pods stuck in `ContainerCreating` | Image still being pulled (normal), or wrong image name | Wait 60-90s, then `kubectl describe pod <name>` to check `Events` |
| `curl: Failed to connect` | Tunnel terminal was closed, or port changed | Re-run `minikube service task-tracker-service --url` and use the new port |
| `ImagePullBackOff` | Image name in `deployment.yaml` doesn't match real Docker Hub repo | Fix `image:` line, then `kubectl apply -f deployment.yaml` |