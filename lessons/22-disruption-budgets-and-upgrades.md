# 22 · Disruption budgets and upgrades

[Previous](21-node-placement-and-topology.md) · [Course map](../README.md) · [Next · Admission and Pod security](23-admission-and-pod-security.md)

## What it means

A PodDisruptionBudget limits voluntary evictions through the eviction API. A drain attempts to move workloads off a node. A cordon only prevents new ordinary scheduling.

## Why you need it

During maintenance a budget protects a minimum number of healthy replicas. It cannot prevent a machine crash, direct deletion or a bad deployment.

## Lab

1. Inspect a budget and simulate a drain on kind. Avoid a real drain on the only node.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl --context kind-course -n study create pdb cards --selector=app=cards --min-available=1
kubectl --context kind-course -n study get pdb cards
kubectl --context kind-course drain course-control-plane --ignore-daemonsets --dry-run=client
kubectl --context kind-course -n study delete pdb cards
```

## Check your result

With two healthy replicas expect one disruption allowed after reconciliation. Local storage warnings are possible. The client simulation does not prove server eviction approval or capacity.

## Think it through

Design an upgrade. Check deprecated APIs, test restore, check spare capacity and budgets, upgrade a test pool, then monitor errors and ready endpoints before proceeding.

---

[Next · Admission and Pod security](23-admission-and-pod-security.md)
