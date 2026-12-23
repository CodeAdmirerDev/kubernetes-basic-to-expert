# 25 · Operators and custom resources

[Previous](24-gitops-and-drift-recovery.md) · [Course map](../README.md) · [Next · Reliability and disaster recovery](26-reliability-and-disaster-recovery.md)

## What it means

A CustomResourceDefinition adds an API type. An operator is a controller that watches resources and implements domain-specific actions such as backup, restore or failover.

## Why you need it

Declaring a type gives you storage and validation. A working controller must still translate the user request into actual operations.

## Lab

1. Compare built-in Deployment observations with any extension types on the cluster. An empty CRD list is valid.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl get crd
kubectl api-resources --api-group=apps
kubectl -n study get deploy cards -o jsonpath='{.metadata.generation}{" / "}{.status.observedGeneration}'
kubectl -n study get deploy cards -o jsonpath='{.status.conditions[*].type}'
```

## Check your result

The observed generation should catch up to the desired generation. Also check Available. A controller can observe a generation without completing its rollout.

## Think it through

Sketch a backup operator that survives a restart after uploading a file. Use a deterministic backup ID, verify existing output, update status and avoid creating another copy. Define when a deletion finalizer should release.

---

[Next · Reliability and disaster recovery](26-reliability-and-disaster-recovery.md)
