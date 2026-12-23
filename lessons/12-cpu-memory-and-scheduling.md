# 12 · CPU memory and scheduling

[Previous](11-readiness-liveness-and-startup.md) · [Course map](../README.md) · [Next · Persistent volumes and claims](13-persistent-volumes-and-claims.md)

## What it means

Requests reserve scheduling capacity. Limits constrain runtime consumption. 1000m CPU is one core and Mi denotes binary mebibytes. The scheduler works from requests and allocatable capacity.

## Why you need it

A lightly used node may reject a new Pod when existing requests consume the available budget. CPU pressure can throttle a container. Exceeding a memory limit can lead to termination.

## Lab

1. Create a disposable Pod with an intentionally impossible CPU request. It should never run on a laptop.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study run huge --image=busybox:1.37 --overrides='{"spec":{"containers":[{"name":"huge","image":"busybox:1.37","resources":{"requests":{"cpu":"999"}}}]}}'
kubectl -n study describe pod huge | tail -12
kubectl describe nodes | grep -A7 'Allocated resources'
kubectl -n study delete pod huge
```

## Check your result

Look for FailedScheduling and Insufficient cpu. If events are empty, repeat describe after a few seconds. A quota may reject the object before scheduling.

## Think it through

Two cards replicas request 50m CPU and 64Mi total. During one surge they request 75m and 96Mi. Add system workloads before choosing a node size.

---

[Next · Persistent volumes and claims](13-persistent-volumes-and-claims.md)
