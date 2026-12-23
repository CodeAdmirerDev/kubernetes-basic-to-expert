# 06 · Services and DNS

[Previous](05-deployments-and-replicasets.md) · [Course map](../README.md) · [Next · Self-healing and scaling](07-self-healing-and-scaling.md)

## What it means

A ClusterIP Service gives clients a stable port and DNS name. EndpointSlices track backend addresses and readiness. The named targetPort http resolves to the Pod port 8080.

## Why you need it

Pod addresses change during updates. Clients can keep calling cards on port 80 while the backend set changes.

## Lab

1. First test from inside the cluster. Then open a tunnel for your laptop. A port forward selects a Pod and cannot prove the normal Service network path works.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study get svc cards
kubectl -n study get endpointslices -l kubernetes.io/service-name=cards
kubectl -n study run reader --image=busybox:1.37 --restart=Never -- sleep 7200
kubectl -n study wait --for=condition=Ready pod/reader --timeout=120s
kubectl -n study exec reader -- nslookup cards.study.svc.cluster.local
kubectl -n study exec reader -- wget -qO- http://cards
kubectl -n study port-forward svc/cards 18080:80
```

## Check your result

Open http://127.0.0.1:18080 and expand a card. Stop the tunnel with Ctrl+C. If reader has finished later, delete it and repeat the run and wait commands.

## Think it through

From another namespace use cards.study instead of cards. If DNS succeeds but the page fails, inspect EndpointSlices, then compare ports and readiness.

---

[Next · Self-healing and scaling](07-self-healing-and-scaling.md)
