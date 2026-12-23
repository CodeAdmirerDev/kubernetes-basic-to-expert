# 05 · Deployments and ReplicaSets

[Previous](04-pods-and-logs.md) · [Course map](../README.md) · [Next · Services and DNS](06-services-and-dns.md)

## What it means

A Deployment manages revisions. Each revision uses a ReplicaSet to maintain matching Pods. Labels are key-value metadata. Selectors identify which objects belong together.

## Why you need it

Replacing a failed replica automatically lets a web service keep operating. Two replicas on a single node still share the same node failure risk.

## Lab

1. Read [deployment.yaml](../capstone/deployment.yaml). Compare the selector with the template labels. Apply the whole directory because the Pods also need a generated page.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl kustomize capstone
kubectl apply -k capstone
kubectl -n study rollout status deployment/cards --timeout=180s
kubectl -n study get deployment,rs,pod -l app=cards
kubectl -n study get deployment cards
kubectl -n study get pods --show-labels
```

## Check your result

The Deployment should report 2/2 ready. The label filter matches Pods and their ReplicaSet. The Deployment itself has no app label, which is why we also query it by name.

## Think it through

Inspect a Pod with -o yaml and find ownerReferences. Follow the chain to the Deployment. What would happen if you edited only a Pod? Its replacement uses the template.

---

[Next · Services and DNS](06-services-and-dns.md)
