# 21 · Node placement and topology

[Previous](20-horizontal-autoscaling.md) · [Course map](../README.md) · [Next · Disruption budgets and upgrades](22-disruption-budgets-and-upgrades.md)

## What it means

A nodeSelector requires matching node labels. Affinity expresses richer placement. A taint repels Pods without a matching toleration. Topology spread controls how unevenly replicas occupy failure domains.

## Why you need it

Two Pods on the same machine fail together. Requiring two different nodes on a one-node cluster can leave a replica Pending.

## Lab

1. On kind, constrain a disposable Pod to a label that does not yet exist. Then make the node eligible.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl --context kind-course -n study run placed --image=busybox:1.37 --restart=Never --overrides='{"spec":{"nodeSelector":{"course-lab":"blue"}}}' -- sleep 600
kubectl --context kind-course -n study describe pod placed | tail
kubectl --context kind-course label node course-control-plane course-lab=blue
kubectl --context kind-course -n study wait --for=condition=Ready pod/placed --timeout=120s
kubectl --context kind-course -n study delete pod placed
kubectl --context kind-course label node course-control-plane course-lab-
```

## Check your result

Expect a scheduling mismatch followed by Ready. A toleration grants eligibility. It does not force the Pod onto a particular node.

## Think it through

For three replicas across three zones, inspect topology.kubernetes.io/zone labels. Decide whether to allow uneven placement during an outage or keep replicas Pending.

---

[Next · Disruption budgets and upgrades](22-disruption-budgets-and-upgrades.md)
