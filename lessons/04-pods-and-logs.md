# 04 · Pods and logs

[Previous](03-namespaces-and-declarative-yaml.md) · [Course map](../README.md) · [Next · Deployments and ReplicaSets](05-deployments-and-replicasets.md)

## What it means

A Pod is the scheduling unit. Its containers share a network identity and may share mounted volumes. A standalone Pod has no controller to replace it after deletion.

## Why you need it

A container restart and a replacement Pod are different events. Use logs for process output and describe for lifecycle events.

## Lab

1. Run a short loop that prints three lines. Observe how restartPolicy Never lets a successful program finish.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study run hello --image=busybox:1.37 --restart=Never -- sh -c 'for i in 1 2 3; do echo "card $i"; sleep 1; done'
kubectl -n study wait --for=jsonpath='{.status.phase}'=Succeeded pod/hello --timeout=120s
kubectl -n study logs hello
kubectl -n study describe pod hello
kubectl -n study delete pod hello
```

## Check your result

Look for card 1 through card 3 and exit code 0. If the Pod cannot start, inspect Events before asking for logs.

## Think it through

Run the command again with exit 2 instead of the loop. Check Failed with get pod, then delete hello. Why did no new Pod appear? No controller owns it.

---

[Next · Deployments and ReplicaSets](05-deployments-and-replicasets.md)
