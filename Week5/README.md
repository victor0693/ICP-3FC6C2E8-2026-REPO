# Week 5 — Monitoring Stack (Prometheus + Grafana)

## Objective
Add observability to the Task Tracker deployment: automatic metrics
collection, dashboards, and alerting — so problems are detected
without a human watching a terminal.

## What Was Built
- Installed `kube-prometheus-stack` via Helm into a dedicated
  `monitoring` namespace
- `monitoring/alert-rule.yaml` — a PrometheusRule that fires if fewer
  than 2 Task Tracker replicas are available for over 2 minutes

## How to Access Grafana
```bash
kubectl get secret -n monitoring monitoring-grafana \
  -o jsonpath="{.data.admin-password}" | base64 --decode

kubectl port-forward -n monitoring svc/monitoring-grafana 3000:80
```
Then visit http://localhost:3000 (user: `admin`)

## Why a Separate Namespace
Monitoring infrastructure is deliberately isolated from the
application (`default` namespace) for clarity and access control —
standard practice in real clusters.

## Why the Alert Has a 2-Minute Delay
Prevents false alarms from brief, self-healed Pod restarts. Alerting
too aggressively causes "alert fatigue," a well-known real-world
reliability problem.

## Troubleshooting
| Issue | Cause | Fix |
|---|---|---|
| `kubectl` connection refused | Minikube stopped running | `minikube start --driver=docker` |
| Grafana page won't load | Port-forward terminal was closed | Re-run the `port-forward` command |