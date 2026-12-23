# 07 · Self-healing and scaling

[Previous](06-services-and-dns.md) · [Course map](../README.md) · [Next · Configuration and Kustomize](08-configuration-and-kustomize.md)

## What it means

Reconciliation repeatedly compares desired replicas with observed replicas. Scaling changes the desired count. Deleting a managed Pod changes only the observed count.

## Why you need it

A controlled failure demonstrates which part of the application recovers and how long it takes.

## Lab

1. Keep reader running. Select one disposable study Pod by label and record its name before removing it.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study scale deployment/cards --replicas=3
kubectl -n study rollout status deployment/cards --timeout=120s
victim=$(kubectl -n study get pod -l app=cards -o jsonpath='{.items[0].metadata.name}')
echo "$victim"
kubectl -n study delete pod "$victim"
kubectl -n study get pods -l app=cards
kubectl -n study scale deployment/cards --replicas=2
kubectl -n study rollout status deployment/cards --timeout=120s
```

## Check your result

A different Pod name should appear. A replacement may be ready before you list it. Check events with kubectl -n study get events if it stays Pending.

## Think it through

Would a port forward to the deleted Pod survive? Reconnect it. A live connection does not automatically migrate to a replacement process.

---

[Next · Configuration and Kustomize](08-configuration-and-kustomize.md)
