# 08 · Configuration and Kustomize

[Previous](07-self-healing-and-scaling.md) · [Course map](../README.md) · [Next · Rolling releases and rollback](09-rolling-releases-and-rollback.md)

## What it means

A ConfigMap contains non-secret settings or files. Kustomize builds related manifests and rewrites references to generated names. The suffix changes with the file contents.

## Why you need it

Changing an ordinary mounted file does not inherently trigger a Deployment rollout. Here the new ConfigMap name changes the Pod template, making the release visible in history.

## Lab

1. Build a second release in a temporary directory so your checkout remains untouched.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
work=$(mktemp -d)
cp -R capstone "$work/site"
sed -i 's/RELEASE 1/RELEASE 2/' "$work/site/index.html"
kubectl apply -k "$work/site"
kubectl -n study rollout status deployment/cards --timeout=120s
kubectl -n study get configmap
kubectl -n study exec reader -- wget -qO- http://cards | grep RELEASE
kubectl -n study rollout history deployment/cards
```

## Check your result

Expect RELEASE 2 and two page ConfigMaps. Kustomize leaves the old object in the namespace. Keep it available for the next exercise.

## Think it through

Compare kubectl kustomize capstone with the temporary render. Find both occurrences of each generated name and explain why both must change together.

---

[Next · Rolling releases and rollback](09-rolling-releases-and-rollback.md)
