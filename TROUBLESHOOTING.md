# Troubleshooting the study cards lab

[Course map](README.md) · [Capstone](capstone/README.md)

Start with read-only observations. Verify your context before changing any resource. Never share a raw kubeconfig, Terraform state, secret value or authorization header.

```bash
kubectl config current-context
kubectl get nodes
kubectl -n study get deploy,rs,pods,svc,endpointslices -o wide
kubectl -n study get events --sort-by=.metadata.creationTimestamp | tail -20
kubectl -n study describe deploy cards
kubectl -n study logs -l app=cards --tail=20 --prefix
```

| Symptom | First check | What to do next |
|---|---|---|
| Cannot connect to API | docker info and kind get clusters locally | Start Docker and select kind-course. On Azure repeat credentials step 5. |
| Pending | Describe the individual Pod and its claim | Compare requests to allocatable CPU, inspect labels, taints and storage provisioning. |
| ImagePullBackOff | Read the actual pull error in events | Check spelling, tag availability, registry limits and network access. |
| CrashLoopBackOff | Run kubectl -n study logs POD_NAME --previous | Replace POD_NAME with the failing name. Inspect exit code, memory and configuration before changing probes. |
| Running but 0/1 | Describe readiness events | Check /index.html, mounted ConfigMap and port 8080. |
| DNS works but HTTP fails | Check endpoint addresses and reader labels | Compare app labels, targetPort and NetworkPolicy. Repeat the smoke test after cleanup. |
| Local address in use | Inspect other port forwards | Use 18081:80 and open port 18081. |
| Rollout stuck | Inspect new ReplicaSet and Pod events | A surge needs capacity. Undo a broken release using lesson 9. |
| HPA shows unknown | Run kubectl top pods -n study | Check metrics API availability and CPU requests. |
| Terraform authorization error | Check subscription ID and failed operation | Ask the sandbox administrator for the missing role or registration. Avoid changing unrelated subscriptions. |
| SKU unavailable | Check VM family quota and region restrictions | Select an eligible system VM size, review new costs, then create a fresh plan. |

After a fix, verify both 2/2 ready replicas and a successful in-cluster HTTP request. Record what failed, which observation distinguished it from another cause and what prevents recurrence.
