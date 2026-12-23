# Before lesson 1

[Course map](README.md) · [First lesson](lessons/01-images-and-containers.md)

## 1. Check your starting point

No previous Kubernetes, Azure or Terraform experience is required. You should be able to open a terminal, change folders and edit a text file. Learn these ideas as you go.

| Idea | Plain-language meaning | Try it |
|---|---|---|
| Shell | Runs a command in the current directory | Run `pwd` and `ls` |
| Process | A running program with an exit code | Run `true` then `echo $?` and expect 0 |
| HTTP | A client requests a path and receives a status and body | `curl -I https://kubernetes.io` shows headers |
| DNS and ports | A name resolves to an address. A port selects the listening program | In localhost:18080 the port is 18080 |
| YAML | Indentation expresses nesting and a dash introduces a list item | Compare containers and ports in [the Deployment](capstone/deployment.yaml) |
| Git | A history of files you can clone and compare | Run `git status` after cloning |

## 2. Prepare a disposable local environment

Use a Linux Bash shell with internet access. The exercises assume GNU sed. Allow roughly 2 CPU cores, 4 GB of available memory and 10 GB of free disk as a starting budget. If resources are tight, close other workloads first.

**Windows users** can open administrator PowerShell and run this once if WSL is missing.

```powershell
wsl --install -d Ubuntu
```

Restart if requested. Finish creating the Ubuntu user. Enable Ubuntu integration in [Docker Desktop for WSL](https://docs.docker.com/desktop/features/wsl/). Use Linux containers. **Run the remaining commands in Ubuntu Bash, not PowerShell.** Keep one Docker installation and one set of tools in the same shell environment.

On Ubuntu, install the basic tools.

```bash
sudo apt-get update
sudo apt-get install -y git curl python3 ca-certificates
```

1. Install [Docker Engine on Linux](https://docs.docker.com/engine/install/) or use Docker Desktop integration. Start Docker. Confirm that your development user can run docker info. Docker daemon access is powerful, so use a trusted development machine.
2. Install [kubectl for Linux](https://kubernetes.io/docs/tasks/tools/install-kubectl-linux/) using the package or verified binary instructions for your CPU architecture. Keep the client within one minor version of the API server.
3. Install [kind](https://kind.sigs.k8s.io/docs/user/quick-start/#installation) for Linux. It creates Kubernetes nodes inside Docker. The course smoke test uses kind v0.30.0.
4. Verify the tools. Stop at the first failure.

```bash
docker info
kubectl version --client
kind version
git --version
python3 --version
git clone https://github.com/CodeAdmirerDev/kubernetes-basic-to-expert.git
cd kubernetes-basic-to-expert
git status
```

## 3. Protect other clusters

Start [lesson 1](lessons/01-images-and-containers.md) now. Lesson 2 creates the cluster and lesson 3 creates study. Never point these labs at a shared or production cluster. After lesson 2, check your context every time you resume.

```bash
kind get clusters
kubectl config use-context kind-course
kubectl config current-context
kubectl get nodes
```

**Stop if the context is not kind-course or the node is not Ready.** Run examples one command at a time. Some labs deliberately produce errors. Ctrl+C exits a watch or port forward without deleting the workload.

## 4. Resume or clean up

After a break, start Docker and repeat the context check. If the reader Pod completed, repeat its creation in lesson 6 after deleting the completed reader. If you prefer a fresh start, the following command deletes the course cluster and its local data.

```bash
kind delete cluster --name course
```

This does not remove Azure resources. Use the [Azure teardown](azure/README.md#8-destroy-and-verify) for those.
