# 11 · Readiness liveness and startup

[Previous](10-secrets-and-runtime-identity.md) · [Course map](../README.md) · [Next · CPU memory and scheduling](12-cpu-memory-and-scheduling.md)

## What it means

Readiness controls whether a Pod should receive traffic. Repeated liveness failures restart its container. A startup probe defers the other two checks while a slow app initializes.

## Why you need it

Restarting an app whenever a shared database slows down can amplify an outage. Use a local liveness test and a readiness test that reflects whether the app can serve.

## Lab

1. Break readiness only. The old replicas remain because maxUnavailable is zero. Inspect the new replica before undoing the change.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study patch deploy cards --type=json -p='[{"op":"replace","path":"/spec/template/spec/containers/0/readinessProbe/httpGet/path","value":"/missing"}]'
kubectl -n study rollout status deploy/cards --timeout=25s
kubectl -n study get pods -l app=cards
kubectl -n study get events --sort-by=.metadata.creationTimestamp | tail
kubectl -n study rollout undo deploy/cards
kubectl -n study rollout status deploy/cards --timeout=120s
```

## Check your result

The first status command should time out. Continue with the next commands. Look for 404, Running but 0/1 ready, and no repeated restarts. The final status must succeed.

## Think it through

A startup probe runs every five seconds with failureThreshold 24. Its approximate failure budget is 120 seconds. What startup duration would you measure before choosing it?

---

[Next · CPU memory and scheduling](12-cpu-memory-and-scheduling.md)
