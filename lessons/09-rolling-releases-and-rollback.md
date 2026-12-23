# 09 · Rolling releases and rollback

[Previous](08-configuration-and-kustomize.md) · [Course map](../README.md) · [Next · Secrets and runtime identity](10-secrets-and-runtime-identity.md)

## What it means

A rolling update replaces a subset of Pods at a time. maxSurge permits extra capacity. maxUnavailable controls how far ready capacity may fall during the update.

## Why you need it

A bad version can be reversed quickly when old templates and the config they reference are still available. A rollback cannot reverse database writes.

## Lab

1. Continue from release 2. Inspect the stored revisions, undo the most recent change, then bring the declared files and live state together.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study rollout history deployment/cards
kubectl -n study rollout undo deployment/cards
kubectl -n study rollout status deployment/cards --timeout=120s
kubectl -n study exec reader -- wget -qO- http://cards | grep RELEASE
kubectl apply -k capstone
```

## Check your result

Expect RELEASE 1 again. If there is no earlier revision, repeat lesson 8 first. With two replicas and one surge, the node needs room for three during release.

## Think it through

Predict the result when the third Pod cannot fit and zero unavailable is required. The update waits, and old ready Pods can keep serving.

---

[Next · Secrets and runtime identity](10-secrets-and-runtime-identity.md)
