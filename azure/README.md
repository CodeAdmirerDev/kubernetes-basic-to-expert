# 28 · Build Azure Kubernetes Service with Terraform

[Course map](../README.md) · [Terraform source](main.tf) · [Application](../capstone/README.md)

**Cost warning** — Keep this optional. AKS Free refers to the cluster management tier. The two worker VMs, disks, IPs, load balancer and network usage can incur charges until deletion. Estimate the chosen region and duration with the [Azure calculator](https://azure.microsoft.com/pricing/calculator/). Use a dedicated learning subscription with a budget alert. An alert does not enforce a spending cap. Reserve enough time to destroy the lab in this session.

## 1. Understand what Terraform owns

Terraform describes infrastructure in HCL. The AzureRM provider calls the Azure API. Terraform state maps each resource address to a real cloud resource. A plan compares that state and current infrastructure with the desired configuration. Applying a reviewed plan requests the changes.

| Block in main.tf | Purpose | What to inspect |
|---|---|---|
| terraform and provider | Select compatible tooling and authenticate through Azure CLI | The provider lock file pins the tested version. Provider auto-registration is off. |
| azurerm_resource_group.lab | Group course resources for cleanup | Use a new, unique name. Never reuse an existing group. |
| azurerm_kubernetes_cluster.lab | Managed control plane and default pool | Two Linux system nodes, four vCPUs each by default. AKS chooses a supported default Kubernetes version. |
| identity | Cluster system-assigned managed identity | AKS manages infrastructure without an application password in source. |
| azure_active_directory_role_based_access_control | Microsoft Entra authentication with Kubernetes RBAC | Local accounts disabled. Members of the nominated group are cluster admins. |
| network_profile | Azure CNI Overlay and Cilium | Pod networking and policy enforcement. The control-plane API is public and authenticated. |
| outputs | Cluster and resource group names | Avoid exporting credentials. |

AKS creates another managed resource group for nodes and networking. Terraform owns the cluster lifecycle. kubectl separately applies the application. No external application ingress, custom VNet, domain or private registry is required.

## 2. Prepare tools and access

Complete the local project first. In the same Ubuntu Bash environment install [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli-linux), [Terraform](https://developer.hashicorp.com/terraform/install), [kubelogin](https://azure.github.io/kubelogin/install.html) and [kubectl](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/). Use Terraform 1.12.2 to match CI.

Ask your administrator for a sandbox subscription with permission to create and remove resource groups and AKS, and retrieve user credentials. Contributor at sandbox subscription scope is one example. Arrange a dedicated Microsoft Entra security group containing only intended lab administrators, including yourself. In the [Entra portal](https://entra.microsoft.com/) open Groups, select the group and copy its **Object ID**. Never use a broad company group, tenant ID or personal user ID here. Azure permission to manage a cluster and Kubernetes permission inside it are separate.

Run from the repository root. Keep this shell open.

```bash
az version
terraform version
kubectl version --client
kubelogin --version
az login
az account list --query '[].{Name:name,Subscription:id}' -o table
read -rp 'Sandbox subscription ID: ' ARM_SUBSCRIPTION_ID
export ARM_SUBSCRIPTION_ID
az account set --subscription "$ARM_SUBSCRIPTION_ID"
az account show --query '{name:name,id:id,tenant:tenantId}' -o table
```

**Stop unless the selected ID and tenant are correct.** Use a clean shell without other Azure service principal environment variables. If login opens the wrong directory, log in with the appropriate tenant before continuing.

## 3. Check registration, quota and inputs

```bash
for ns in Microsoft.ContainerService Microsoft.Compute Microsoft.Network Microsoft.Storage Microsoft.ManagedIdentity Microsoft.OperationsManagement Microsoft.OperationalInsights; do
  az provider show -n "$ns" --query '[namespace,registrationState]' -o tsv
done
az vm list-usage -l centralindia -o table
az vm list-skus -l centralindia --size Standard_D4s_v5 --all --query '[].{name:name,restrictions:restrictions}' -o json
read -rp 'Dedicated Entra security group object ID: ' TF_VAR_admin_group_id
export TF_VAR_admin_group_id
export TF_VAR_lab_name="cards$(date +%s)"
az group exists --name "rg-$TF_VAR_lab_name"
```

Expect false for group existence. If true, choose a different name. Record the lab name privately for cleanup. If required namespaces are unregistered, ask the subscription administrator to register them. An authorized administrator can use `az provider register --namespace Microsoft.ContainerService --wait` for example. Registration affects the subscription.

Check both regional and VM family quotas for at least eight available vCPUs and headroom for upgrades. Review restrictions. If needed set `export TF_VAR_location=eastus` or `export TF_VAR_vm_size=Standard_D4s_v5` to an approved alternative, repeat quota and SKU checks for that combination, and review pricing. See [system pool requirements](https://learn.microsoft.com/azure/aks/use-system-pools). No subscription is guaranteed capacity.

## 4. Plan and provision

```bash
terraform -chdir=azure init
terraform -chdir=azure fmt -check
terraform -chdir=azure validate
terraform -chdir=azure plan -out=lab.tfplan
terraform -chdir=azure show lab.tfplan
```

**Check the plan before spending money.** A clean lab should show two Terraform resources to add, zero to change and zero to destroy. The VM instances are managed inside AKS. Check region, group, VM size, node count and admin group. Keep the state, backup and plan private. Never commit them or delete state before cleanup. This exercise uses local state for one learner. Teams should use a secured remote backend with locking and access controls.

Only when you accept the cost and plan, run the following. Applying a saved plan does not prompt again.

```bash
terraform -chdir=azure apply lab.tfplan
terraform -chdir=azure output
```

If creation partially fails, inspect Terraform state and the Azure portal before retrying. Use step 8 even after partial creation.

## 5. Connect to AKS

Keep the cloud kubeconfig separate so the original local context remains unchanged. Use the same shell for all further steps. Never upload this file.

```bash
RG=$(terraform -chdir=azure output -raw group)
AKS=$(terraform -chdir=azure output -raw cluster)
NODE_RG=$(terraform -chdir=azure output -raw node_group)
export KUBECONFIG="$(mktemp -d)/lab.kubeconfig"
az aks get-credentials --resource-group "$RG" --name "$AKS" --file "$KUBECONFIG"
kubelogin convert-kubeconfig -l azurecli
kubectl config current-context
echo "$AKS"
kubectl get nodes -o wide
kubectl auth can-i create namespaces
```

Expect the AKS name, two Ready nodes and yes. If access is denied, check tenant, group membership, token refresh and cluster-user credential permissions. Do not bypass authentication with admin credentials.

## 6. Deploy and demonstrate

Follow [capstone steps 2–4](../capstone/README.md#2-deploy-from-the-repository-root) using this AKS shell. Check the AKS context before every change. Do not run kind-specific commands or delete other namespaces.

```bash
kubectl -n study get pods -o wide
kubectl -n study get svc cards
kubectl -n study get endpointslices -l kubernetes.io/service-name=cards
```

Compare node placement. The scheduler can place both replicas together. Demonstrate [NetworkPolicy](../lessons/17-networkpolicy-and-traffic-isolation.md) with the reader Pod, remove the policy and try [autoscaling](../lessons/20-horizontal-autoscaling.md) once metrics are available. Do not install another metrics component if one already runs.

## 7. Explain the production gap

This lab uses a public authenticated API, local Terraform state, a mutable image tag, a small system pool and no application TLS endpoint. Before using real data, design private API access or approved network restrictions, separate user pools across zones, controlled egress, immutable scanned images, scoped identities, backups, monitoring and a tested upgrade strategy. A private API needs a network path from your administration environment.

## 8. Destroy and verify

Stop port forwarding. Confirm the Azure subscription and group names match your lab. If the shell was lost, restore the original subscription, lab name, admin group and any region or size overrides. Reuse the original state directory. Reconnect via step 5 if the cluster exists. Do not generate another lab name.

```bash
az account show --query id -o tsv
terraform -chdir=azure state list
terraform -chdir=azure output
kubectl config current-context
```

Only on the verified lab cluster, delete the course namespace. Skip this command if AKS never came up.

```bash
kubectl delete namespace study --ignore-not-found
```

Review the destruction plan. Stop if it mentions any unrelated resource. Run destroy and type yes only after checking the interactive plan.

```bash
terraform -chdir=azure plan -destroy
terraform -chdir=azure destroy
terraform -chdir=azure state list
az group exists --name "$RG"
az group exists --name "$NODE_RG"
```

Expect empty state and false twice. If creation failed before outputs existed, look up the recorded group in the [Azure portal](https://portal.azure.com/) and inspect related resources manually. If deletion is still pending, wait and check again. Investigate locks or permission errors with the administrator. **Do not assume cleanup succeeded because kubectl disconnected.**

After verification remove only this lab's temporary kubeconfig and saved plan. Check the path first. Skip file removal if the shell or path changed.

```bash
echo "$KUBECONFIG"
if [[ "$KUBECONFIG" == /tmp/tmp.*/lab.kubeconfig ]]; then rm -f -- "$KUBECONFIG"; fi
unset KUBECONFIG
rm -f azure/lab.tfplan
```

[Microsoft Terraform quickstart](https://learn.microsoft.com/azure/aks/learn/quick-kubernetes-deploy-terraform) · [Entra authentication](https://learn.microsoft.com/azure/aks/entra-id-control-plane-authentication) · [AKS pricing](https://azure.microsoft.com/pricing/details/kubernetes-service/)
