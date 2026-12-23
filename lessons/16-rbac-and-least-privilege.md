# 16 · RBAC and least privilege

[Previous](15-jobs-and-cronjobs.md) · [Course map](../README.md) · [Next · NetworkPolicy and traffic isolation](17-networkpolicy-and-traffic-isolation.md)

## What it means

Role-based access control combines verbs, resources and subjects. A Role contains namespace permissions. A RoleBinding gives those rules to an identity.

## Why you need it

A monitoring process might need to read Pods without reading credentials or changing workloads. Test both what is allowed and what must be denied.

## Lab

1. Run on your own kind cluster where the learner has impersonation permission. No token needs to be copied.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study create serviceaccount observer
kubectl -n study create role inspect --verb=get,list --resource=pods
kubectl -n study create rolebinding inspect --role=inspect --serviceaccount=study:observer
who=system:serviceaccount:study:observer
kubectl -n study auth can-i list pods --as="$who"
kubectl -n study auth can-i get secrets --as="$who"
kubectl -n study delete rolebinding inspect
kubectl -n study delete role inspect
kubectl -n study delete serviceaccount observer
```

## Check your result

Expect yes then no. The intentional no returns nonzero. An impersonation error means the testing user lacks authority to perform this check.

## Think it through

Does get pods include reading logs? Logs use the pods/log subresource. Grant only that additional read permission if the observer actually needs it.

---

[Next · NetworkPolicy and traffic isolation](17-networkpolicy-and-traffic-isolation.md)
