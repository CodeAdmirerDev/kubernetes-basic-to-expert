# 18 · External traffic and TLS

[Previous](17-networkpolicy-and-traffic-isolation.md) · [Course map](../README.md) · [Next · Observability and failure diagnosis](19-observability-and-failure-diagnosis.md)

## What it means

A LoadBalancer Service requests a provider endpoint. An Ingress controller routes HTTP by host and path. Gateway API separates infrastructure ownership from application routes. TLS protects requests in transit.

## Why you need it

A public IP per service can cost money. Sharing an HTTP gateway can centralize certificates and routing, but requires a compatible implementation.

## Lab

1. Generate a route locally. The example assumes a controller class called example and a TLS Secret issued separately. Do not apply it.
2. Run each line from the repository root in Bash. Read **Check your result** first if a command is meant to fail.

```bash
kubectl -n study create ingress cards-route --class=example --rule="cards.example.com/*=cards:80,tls=cards-cert" --dry-run=client -o yaml
kubectl get ingressclass
kubectl api-resources | grep -E 'gatewayclasses|httproutes|ingresses'
kubectl -n study get svc cards
```

## Check your result

Find the host, backend Service port and TLS secretName. No installed class is normal in kind. For new designs investigate Gateway API and a supported controller before opening an endpoint.

## Think it through

Trace a 502 from gateway to Service to ready endpoints. A hostname mismatch during TLS happens earlier. Check DNS, certificate names and expiry first.

---

[Next · Observability and failure diagnosis](19-observability-and-failure-diagnosis.md)
