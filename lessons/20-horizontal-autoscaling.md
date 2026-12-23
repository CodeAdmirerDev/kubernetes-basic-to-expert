# 20 · Horizontal autoscaling

[Previous](19-observability-and-failure-diagnosis.md) · [Course map](../README.md) · [Next · Node placement and topology](21-node-placement-and-topology.md)

## What it means

The HorizontalPodAutoscaler changes replicas to approach a target metric. Node autoscaling adds or removes machines. A CPU utilization target uses observed CPU relative to requests.

## Why you need it

More replicas may share a traffic spike. They cannot help if the bottleneck is a saturated database or the cluster has no capacity to place them.

## Lab

1. Use a cluster with the resource metrics API. If top fails on kind, inspect the manifest and repeat on AKS when metrics are ready.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study top pods
kubectl -n study apply -f labs/hpa.yaml
kubectl -n study describe hpa cards
kubectl -n study get hpa cards
kubectl -n study delete -f labs/hpa.yaml
kubectl -n study scale deploy/cards --replicas=2
```

## Check your result

The target is 60% of 25m per Pod, about 15m. Unknown metrics can indicate missing samples or metrics-server. The minimum remains two. Avoid continuous writes to spec.replicas while the HPA owns scale.

## Think it through

Two ready replicas average 90% against 60%. The simplified recommendation is ceil(2 × 90/60) = 3. Stabilization, missing data and policies affect the real decision.

---

[Next · Node placement and topology](21-node-placement-and-topology.md)
