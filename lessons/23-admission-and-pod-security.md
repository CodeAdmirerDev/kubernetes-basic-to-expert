# 23 · Admission and Pod security

[Previous](22-disruption-budgets-and-upgrades.md) · [Course map](../README.md) · [Next · GitOps and drift recovery](24-gitops-and-drift-recovery.md)

## What it means

Admission evaluates writes after authorization. Pod Security Admission can audit, warn or enforce baseline and restricted rules for a namespace.

## Why you need it

An authorized developer can accidentally submit a privileged workload. Admission places guardrails around the specification before a Pod runs.

## Lab

1. Use a separate empty namespace. Attempt a server dry run with a default Pod and then submit the hardened study template as a Pod for validation.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl --context kind-course create namespace guarded
kubectl --context kind-course label namespace guarded pod-security.kubernetes.io/enforce=restricted
kubectl --context kind-course -n guarded run plain --image=busybox:1.37 --dry-run=server -- sleep 5
kubectl --context kind-course -n study get deploy cards -o json | python3 -c 'import json,sys; t=json.load(sys.stdin)["spec"]["template"]; print(json.dumps(dict(apiVersion="v1",kind="Pod",metadata={"name":"safe"},spec=t["spec"])))' | kubectl --context kind-course -n guarded create --dry-run=server -f -
kubectl --context kind-course delete namespace guarded
```

## Check your result

Expect the first Pod to be forbidden and the second to pass admission. The dry run does not mount the missing page. Inspect non-root execution, dropped capabilities, seccomp and privilege escalation in the Deployment.

## Think it through

Why might a Deployment be accepted yet fail to produce Pods? Inspect its ReplicaSet events for admission failures on the generated Pods.

---

[Next · GitOps and drift recovery](24-gitops-and-drift-recovery.md)
