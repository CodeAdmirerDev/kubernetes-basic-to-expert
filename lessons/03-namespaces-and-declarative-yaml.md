# 03 · Namespaces and declarative YAML

[Previous](02-clusters-and-the-control-plane.md) · [Course map](../README.md) · [Next · Pods and logs](04-pods-and-logs.md)

## What it means

A context chooses a cluster, credentials and an optional namespace. A namespace scopes names. A manifest describes a resource with apiVersion, kind, metadata and usually spec. The server reports observations in status.

## Why you need it

Applying desired state repeatedly is useful for recovery. A namespace alone does not isolate network traffic or constrain permissions.

## Lab

1. Generate YAML without creating anything. Inspect the result, then apply the same file twice. Keep using explicit -n study flags.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl create namespace study --dry-run=client -o yaml > /tmp/study.yaml
cat /tmp/study.yaml
kubectl apply -f /tmp/study.yaml
kubectl apply -f /tmp/study.yaml
kubectl get namespace study -o yaml
kubectl explain pod.spec.containers
```

## Check your result

The second apply should report unchanged. Namespace is cluster-scoped, so its own metadata does not need a namespace. A YAML indentation error often places a field under the wrong parent.

## Think it through

Find status.phase. Active means new namespaced resources can be created. Which fields belong in source control? Keep intent and leave generated status and identifiers out.

---

[Next · Pods and logs](04-pods-and-logs.md)
