# 26 · Reliability and disaster recovery

[Previous](25-operators-and-custom-resources.md) · [Course map](../README.md) · [Next · Capstone](../capstone/README.md)

## What it means

A service level objective sets a measurable reliability target. RTO is the recovery time objective. RPO is the acceptable data loss measured in time.

## Why you need it

A successful rollout proves little about recovery from deletion. A stateless site can be rebuilt from Git. Mutable databases need separate backups and restore drills.

## Lab

1. Use only the disposable kind cluster. Confirm that study contains only lab resources. Time a clean rebuild of the cards service.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl --context kind-course -n study get all,pvc,configmap
kubectl --context kind-course delete namespace study
start=$(date +%s)
kubectl --context kind-course create namespace study
kubectl --context kind-course apply -k capstone
kubectl --context kind-course -n study rollout status deploy/cards --timeout=180s
kubectl --context kind-course -n study run verify --rm -i --restart=Never --image=busybox:1.37 -- wget -qO- http://cards
echo "$(( $(date +%s) - start )) seconds"
```

## Check your result

Expect the original RELEASE 1. Record elapsed time and whether HTTP succeeded. The clock excludes cluster provisioning and incident detection. Never run this deletion against shared data.

## Think it through

A 99.9% time-based target over 30 days permits 43.2 minutes of downtime. Compare your measured rebuild with that budget. List the additional time needed for DNS and data restoration.

---

[Next · Capstone](../capstone/README.md)
