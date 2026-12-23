# 27 · Study cards on Kubernetes

[Course map](../README.md) · [Azure deployment](../azure/README.md)

**Brief** — Ship an interactive revision page for a study group. A reader must be able to expand three questions. A release should survive the loss of one replica and allow a return to the previous page. Keep the application off the public internet.

## 1. Trace a request

```mermaid
flowchart TD
    C[In-cluster reader] --> S[Service cards port 80]
    S --> A[Ready Pod A port 8080]
    S --> B[Ready Pod B port 8080]
    M[Generated page ConfigMap] -->|read-only files| A
    M -->|read-only files| B
    D[Deployment] --> R[ReplicaSet]
    R -->|maintains| A
    R -->|maintains| B
```

Read [index.html](index.html) first. It uses native HTML details elements. [Kustomize](kustomization.yaml) stores the small file in a ConfigMap. The [Deployment](deployment.yaml) mounts it into an unprivileged NGINX container. The [Service](service.yaml) selects ready backends with the app label. For a larger site, package assets in an immutable image instead of a ConfigMap.

## 2. Deploy from the repository root

Use the kind-course context from [setup](../START.md) or the dedicated AKS context from [Azure step 5](../azure/README.md#5-connect-to-aks). Verify the target first and stop on any mismatch.

```bash
kubectl config current-context
kubectl get nodes
kubectl create namespace study --dry-run=client -o yaml | kubectl apply -f -
kubectl kustomize capstone
kubectl apply -k capstone
kubectl -n study rollout status deploy/cards --timeout=180s
kubectl -n study get deploy,rs,pods,svc,endpointslices
```

Look for 2/2 ready, two backend addresses and a ClusterIP. If the rollout stalls, use [diagnostics](../TROUBLESHOOTING.md).

## 3. Prove that it works

```bash
kubectl -n study run smoke --image=busybox:1.37 --restart=Never -- wget -qO- http://cards
kubectl -n study wait --for=jsonpath='{.status.phase}'=Succeeded pod/smoke --timeout=90s
kubectl -n study logs smoke | grep 'RELEASE 1'
kubectl -n study delete pod smoke
kubectl -n study port-forward svc/cards 18080:80
```

Open http://127.0.0.1:18080 in your browser. Expand each question. Press Ctrl+C to end the tunnel. For a second shell on AKS, export the same KUBECONFIG first. The internal smoke Pod tests DNS and routing independently of the tunnel.

## 4. Demonstrate recovery and delivery

1. [Delete one replica](../lessons/07-self-healing-and-scaling.md) and verify a replacement appears. Record both names and recovery time. Run step 3 again.
2. Create reader using [lesson 6](../lessons/06-services-and-dns.md) if missing. Follow [lesson 8](../lessons/08-configuration-and-kustomize.md) to publish release 2. Verify the changed release inside the cluster.
3. [Undo the rollout](../lessons/09-rolling-releases-and-rollback.md) and prove release 1 is restored. If repeating the exercise, keep both generated ConfigMaps until rollback finishes.
4. Explain why two replicas on one node cannot guarantee availability during node failure. Propose a second failure domain, placement rules and maintenance capacity.

## 5. Submit your evidence

Record the target environment, ready replica count, HTTP result, release before and after rollback, recovery time and cleanup evidence. Remove tokens, private identifiers and kubeconfig details from any shared output. A passing submission demonstrates all six checks.

**Local finish** — run `kind delete cluster --name course` when finished. **Cloud finish** — return to [Azure cleanup](../azure/README.md#8-destroy-and-verify). Deleting a namespace alone leaves Azure compute running.
