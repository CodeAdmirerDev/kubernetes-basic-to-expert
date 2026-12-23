# 14 · StatefulSets and DaemonSets

[Previous](13-persistent-volumes-and-claims.md) · [Course map](../README.md) · [Next · Jobs and CronJobs](15-jobs-and-cronjobs.md)

## What it means

A StatefulSet assigns stable ordinal names and can give each replica its own claim. A DaemonSet runs an instance on each eligible node. A Deployment suits interchangeable replicas.

## Why you need it

A database member might need its old identity and disk. A log collector often needs local access on every worker. The study cards need neither.

## Lab

1. Inspect node agents, then generate a headless Service definition locally. Headless Services provide endpoint discovery without allocating a virtual Service IP.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n kube-system get daemonsets -o wide
kubectl explain statefulset.spec.volumeClaimTemplates
kubectl explain statefulset.spec.serviceName
kubectl create service clusterip peers --clusterip=None --tcp=7000:7000 --dry-run=client -o yaml
```

## Check your result

Look for a desired DaemonSet count matching eligible nodes and clusterIP None in the generated manifest. The dry run creates nothing.

## Think it through

For a StatefulSet named store with serviceName peers in study, predict the first member name and DNS. Expect store-0 and store-0.peers.study.svc.cluster.local when DNS records are available. Replication still belongs to the application.

---

[Next · Jobs and CronJobs](15-jobs-and-cronjobs.md)
