# 15 · Jobs and CronJobs

[Previous](14-statefulsets-and-daemonsets.md) · [Course map](../README.md) · [Next · RBAC and least privilege](16-rbac-and-least-privilege.md)

## What it means

A Job tracks successful completions. A CronJob creates Jobs on a schedule. A Deployment keeps replicas running indefinitely.

## Why you need it

Use a Job to check a generated page or process a batch. A retry may run code twice, so design a stable operation key such as report date.

## Lab

1. Create a scheduled check suspended from the start. Launch one Job from its template without waiting for midnight.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study create cronjob page-check --schedule="0 0 * * *" --image=busybox:1.37 --dry-run=client -o yaml -- wget -qO- http://cards | kubectl patch --local -f - --type=merge -p '{"spec":{"suspend":true,"concurrencyPolicy":"Forbid"}}' -o yaml | kubectl -n study apply -f -
kubectl -n study create job check-now --from=cronjob/page-check
kubectl -n study wait --for=condition=complete job/check-now --timeout=120s
kubectl -n study logs job/check-now | grep RELEASE
kubectl -n study delete job check-now
kubectl -n study delete cronjob page-check
```

## Check your result

Expect a release line. Forbid prevents overlap between scheduled Jobs from this CronJob. Specify spec.timeZone for a real schedule, for example Asia/Kolkata.

## Think it through

If midnight processing lasts 26 hours, what happens to the next scheduled start? With Forbid it can be skipped while the prior run remains active.

---

[Next · RBAC and least privilege](16-rbac-and-least-privilege.md)
