# 24 · GitOps and drift recovery

[Previous](23-admission-and-pod-security.md) · [Course map](../README.md) · [Next · Operators and custom resources](25-operators-and-custom-resources.md)

## What it means

GitOps uses versioned desired state and a reconciler to compare and apply changes. Drift is a difference between declared and live state. Helm packages templates and values. Kustomize transforms ordinary YAML.

## Why you need it

An emergency manual change can disappear in the next sync. Document who owns replica counts, image versions and generated objects.

## Lab

1. Simulate reconciliation manually. This course installs no continuously running GitOps controller. Ensure the HPA is removed.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study scale deployment/cards --replicas=3
kubectl diff -k capstone
kubectl apply -k capstone
kubectl -n study rollout status deploy/cards --timeout=120s
kubectl -n study get deployment cards
```

## Check your result

Diff normally exits 1 when it detects changes. Review the replica difference before applying. Exit codes above 1 indicate an error. Expect two desired replicas afterward.

## Think it through

Propose a pull request check for a changed Service selector. Schema checks may pass, so also run an in-cluster HTTP request as this repository does.

---

[Next · Operators and custom resources](25-operators-and-custom-resources.md)
