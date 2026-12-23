# 19 · Observability and failure diagnosis

[Previous](18-external-traffic-and-tls.md) · [Course map](../README.md) · [Next · Horizontal autoscaling](20-horizontal-autoscaling.md)

## What it means

Events describe lifecycle decisions. Logs show process output. Metrics summarize resource consumption. Traces connect requests across services.

## Why you need it

Choosing the right signal saves time. An image download failure has no application logs. A process that already exited may have useful previous logs.

## Lab

1. Reproduce a crash safely in a separate Pod. Inspect both the last exit and the restart delay.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study run broken --image=busybox:1.37 --restart=Always -- sh -c 'echo missing-setting >&2; exit 1'
kubectl -n study get pod broken -w
kubectl -n study logs broken --previous
kubectl -n study describe pod broken | tail -20
kubectl -n study delete pod broken
```

## Check your result

After at least one restart press Ctrl+C to leave the watch. Expect missing-setting. CrashLoopBackOff describes repeated failures and delay. The exit code and logs tell you why.

## Think it through

If users see slow requests but CPU is low, compare request latency, dependency timeouts and error rate. Which signal would show a slow database span? A distributed trace.

---

[Next · Horizontal autoscaling](20-horizontal-autoscaling.md)
