# 17 · NetworkPolicy and traffic isolation

[Previous](16-rbac-and-least-privilege.md) · [Course map](../README.md) · [Next · External traffic and TLS](18-external-traffic-and-tls.md)

## What it means

A NetworkPolicy selects Pods and defines allowed traffic. Ingress governs inbound connections and egress governs outbound connections. The networking implementation must enforce policy.

## Why you need it

A Service name alone permits no access control. Isolate the web Pods so only readers in study with the expected label can reach port 8080.

## Lab

1. Inspect [policy.yaml](../labs/policy.yaml). Run on a policy-capable cluster. If your kind networking lacks enforcement, repeat during the AKS lab with Cilium. Use a fresh reader from lesson 6.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study exec reader -- wget -T 3 -qO- http://cards
kubectl -n study apply -f labs/policy.yaml
kubectl -n study get networkpolicy
kubectl -n study exec reader -- wget -T 3 -qO- http://cards
kubectl -n study label pod reader reader=yes --overwrite
kubectl -n study exec reader -- wget -T 3 -qO- http://cards
kubectl -n study delete -f labs/policy.yaml
kubectl -n study label pod reader reader-
```

## Check your result

Expect success, timeout, success after policy propagation. Retry the middle request after a few seconds before adding the label. If all succeed, inspect plugin support and other additive policies. A saved manifest alone proves nothing about enforcement.

## Think it through

Why 8080 instead of 80? The policy targets destination Pods. Restrict who may edit labels because a client that can assign its own trusted label can gain access.

---

[Next · External traffic and TLS](18-external-traffic-and-tls.md)
