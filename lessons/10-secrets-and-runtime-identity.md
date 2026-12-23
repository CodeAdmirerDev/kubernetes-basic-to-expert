# 10 · Secrets and runtime identity

[Previous](09-rolling-releases-and-rollback.md) · [Course map](../README.md) · [Next · Readiness liveness and startup](11-readiness-liveness-and-startup.md)

## What it means

A Secret is an API object for sensitive values. Base64 represents bytes and offers no confidentiality. A ServiceAccount identifies a workload to the Kubernetes API.

## Why you need it

An application serving static files needs no Kubernetes token. Limiting access reduces what someone can do through a compromised process.

## Lab

1. Use a fake value only. Read metadata and key names without printing the value, then inspect the token setting in the cards template.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study create secret generic demo --from-literal=example=practice-only
kubectl -n study describe secret demo
kubectl -n study get deploy cards -o jsonpath='{.spec.template.spec.automountServiceAccountToken}'
kubectl -n study delete secret demo
```

## Check your result

The description reports the size of example. The template prints false. Avoid real secrets in shell history, screenshots, logs, manifests and Terraform output.

## Think it through

For a database password, use a controlled secret store, scoped access, encryption at rest and rotation. If injected as an environment variable, plan a restart after rotation.

---

[Next · Readiness liveness and startup](11-readiness-liveness-and-startup.md)
