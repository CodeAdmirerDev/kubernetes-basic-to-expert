# 13 · Persistent volumes and claims

[Previous](12-cpu-memory-and-scheduling.md) · [Course map](../README.md) · [Next · StatefulSets and DaemonSets](14-statefulsets-and-daemonsets.md)

## What it means

A PersistentVolumeClaim requests storage. A StorageClass describes provisioning. A PersistentVolume represents backing storage. A mounted claim can survive Pod replacement.

## Why you need it

Container files disappear with the container. An emptyDir survives a container restart in the same Pod, while a claim can outlive the Pod. Neither automatically provides backups.

## Lab

1. Use kind only. Check for a default StorageClass before continuing. The writer mounts the same claim twice across two Pod lifetimes.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl get storageclass
kubectl -n study apply -f labs/storage.yaml
kubectl -n study wait --for=condition=Ready pod/writer --timeout=120s
kubectl -n study exec writer -- sh -c 'echo first-card > /notes/title'
kubectl -n study delete pod writer
kubectl -n study apply -f labs/storage.yaml
kubectl -n study wait --for=condition=Ready pod/writer --timeout=120s
kubectl -n study exec writer -- cat /notes/title
kubectl -n study get pvc
kubectl -n study delete pod writer
kubectl -n study delete pvc notes
```

## Check your result

The replacement reads first-card. For Pending, describe the claim and check the provisioner. The last command can destroy the disk under a Delete reclaim policy. Use disposable data.

## Think it through

Would local kind storage survive cluster deletion? Assume it will be lost. Test restoring an external copy before relying on a backup.

---

[Next · StatefulSets and DaemonSets](14-statefulsets-and-daemonsets.md)
