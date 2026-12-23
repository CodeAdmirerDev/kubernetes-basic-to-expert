# Kubernetes · Basic to Expert

[![Course checks](https://github.com/CodeAdmirerDev/kubernetes-basic-to-expert/actions/workflows/test.yml/badge.svg)](https://github.com/CodeAdmirerDev/kubernetes-basic-to-expert/actions/workflows/test.yml)

**Build a study cards website, break it on purpose, recover it, then run it on Azure Kubernetes Service (AKS).** The same manifests work on your laptop and in Azure. No Azure account is needed for the local path.

[Start here](START.md) · [Capstone brief](capstone/README.md) · [Terraform and AKS](azure/README.md) · [Troubleshooting](TROUBLESHOOTING.md)

## What Kubernetes does

Imagine a site that should always have two healthy copies. A script can start both once. Kubernetes stores the desired count, watches what is actually running and works to close the gap. A Service gives clients one address while replicas change. You still own the application, access rules, health checks, backups and cost.

For a single static site, managed static hosting is usually simpler. We use a small site so the infrastructure is easy to inspect. Kubernetes becomes useful when multiple services need independent rollouts, scheduling and recovery across machines.

## How to study

1. Complete [the prerequisites](START.md). Run the numbered lessons in order on a disposable cluster. A lesson may reuse resources from an earlier one.
2. Before each command, predict the result. Record the observed output and explain any difference. Each chapter includes a failure mode or design question.
3. Finish the [local acceptance test](capstone/README.md). Then choose whether to provision Azure. **The cloud lab costs money.**
4. Demonstrate a safe rollback and recovery. Explain where the local one-node design would fail before proposing a production deployment.

## Course map

### Foundations

- [01 · Images and containers](lessons/01-images-and-containers.md)
- [02 · Clusters and the control plane](lessons/02-clusters-and-the-control-plane.md)
- [03 · Namespaces and declarative YAML](lessons/03-namespaces-and-declarative-yaml.md)
- [04 · Pods and logs](lessons/04-pods-and-logs.md)

### Running and updating a web service

- [05 · Deployments and ReplicaSets](lessons/05-deployments-and-replicasets.md)
- [06 · Services and DNS](lessons/06-services-and-dns.md)
- [07 · Self-healing and scaling](lessons/07-self-healing-and-scaling.md)
- [08 · Configuration and Kustomize](lessons/08-configuration-and-kustomize.md)
- [09 · Rolling releases and rollback](lessons/09-rolling-releases-and-rollback.md)

### Configuration, health and storage

- [10 · Secrets and runtime identity](lessons/10-secrets-and-runtime-identity.md)
- [11 · Readiness liveness and startup](lessons/11-readiness-liveness-and-startup.md)
- [12 · CPU memory and scheduling](lessons/12-cpu-memory-and-scheduling.md)
- [13 · Persistent volumes and claims](lessons/13-persistent-volumes-and-claims.md)
- [14 · StatefulSets and DaemonSets](lessons/14-statefulsets-and-daemonsets.md)

### Workloads, permissions and traffic

- [15 · Jobs and CronJobs](lessons/15-jobs-and-cronjobs.md)
- [16 · RBAC and least privilege](lessons/16-rbac-and-least-privilege.md)
- [17 · NetworkPolicy and traffic isolation](lessons/17-networkpolicy-and-traffic-isolation.md)
- [18 · External traffic and TLS](lessons/18-external-traffic-and-tls.md)

### Operating a cluster

- [19 · Observability and failure diagnosis](lessons/19-observability-and-failure-diagnosis.md)
- [20 · Horizontal autoscaling](lessons/20-horizontal-autoscaling.md)
- [21 · Node placement and topology](lessons/21-node-placement-and-topology.md)
- [22 · Disruption budgets and upgrades](lessons/22-disruption-budgets-and-upgrades.md)

### Advanced design and recovery

- [23 · Admission and Pod security](lessons/23-admission-and-pod-security.md)
- [24 · GitOps and drift recovery](lessons/24-gitops-and-drift-recovery.md)
- [25 · Operators and custom resources](lessons/25-operators-and-custom-resources.md)
- [26 · Reliability and disaster recovery](lessons/26-reliability-and-disaster-recovery.md)

### Final project

- [27 · Deploy, test and recover the study cards site](capstone/README.md)
- [28 · Provision AKS with Terraform, deploy and destroy](azure/README.md)

## Where things live

| Folder | What to open |
|---|---|
| [lessons](lessons/) | One Markdown guide per topic |
| [labs](labs/) | Optional storage, scaling and traffic exercises |
| [capstone](capstone/) | HTML page, Kustomize configuration, Deployment and Service |
| [azure](azure/) | Terraform source, provider lock and guided cloud lab |

[Course checks](.github/workflows/test.yml) run Terraform validation and a disposable kind smoke test when infrastructure or application files change. They never run terraform apply. These checks do not certify a particular subscription, VM quota, or production architecture.

## Further reading

[Kubernetes concepts](https://kubernetes.io/docs/concepts/) · [kubectl quick reference](https://kubernetes.io/docs/reference/kubectl/quick-reference/) · [kind quick start](https://kind.sigs.k8s.io/docs/user/quick-start/) · [AKS documentation](https://learn.microsoft.com/azure/aks/) · [AzureRM cluster reference](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/kubernetes_cluster)
