# 02 · Clusters and the control plane

[Previous](01-images-and-containers.md) · [Course map](../README.md) · [Next · Namespaces and declarative YAML](03-namespaces-and-declarative-yaml.md)

## What it means

A cluster combines a control plane with worker capacity. The API server accepts requests, etcd stores cluster state, controllers reconcile it and the scheduler selects nodes. A kubelet on each node asks a runtime to start containers.

## Why you need it

This divides a deployment into observable steps. A Pod with no assigned node points to a different problem than one failing to download an image.

## Lab

1. kind models nodes as Docker containers. Its single node also runs control-plane components. Managed AKS hides most control-plane Pods.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kind create cluster --name course --wait 150s
kubectl config current-context
kubectl cluster-info
kubectl get nodes -o wide
kubectl -n kube-system get pods
```

## Check your result

Stop unless the context is kind-course. Look for a Ready node and CoreDNS. If creation fails, check docker info and available RAM. If the cluster exists, use kubectl config use-context kind-course.

## Think it through

Find the scheduler and API server. Which component would you investigate if all new Pods stayed unassigned? Start with scheduler events.

---

[Next · Namespaces and declarative YAML](03-namespaces-and-declarative-yaml.md)
