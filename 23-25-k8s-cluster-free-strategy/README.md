# 23 & 25. Kubernetes Orchestration & Parallel Execution Strategy

## Project Objective
This module focuses on complex cluster bootstrapping and performance optimization.
1. **Challenge 23:** Deploying a functional **Kubernetes (K8s) Cluster** from scratch using `kubeadm`, including master initialization and worker node joining.
2. **Challenge 25:** Implementing the `strategy: free` directive to enable parallel task execution, significantly reducing deployment time.

---

## Challenge Breakdown

### 25. Parallel Execution (`strategy: free`)
By default, Ansible uses the `linear` strategy, where it waits for a task to finish on all hosts before moving to the next.
* **Mechanism:** Using `strategy: free` allows each host to race through the entire list of tasks as fast as it can, without waiting for other hosts.
* **Use Case:** This was applied during the "K8s Components Installation" phase. Since node-01 might have a faster network or CPU than node-02, it can finish installing Docker and Kubelet early without being throttled by the slower node.

### 23. Kubernetes Cluster Deployment (`kubeadm`)
A multi-tier deployment logic was implemented to build the cluster:
* **Prerequisites:** Automated the critical system tweaks required for K8s, such as disabling swap memory and setting up the modern `pkgs.k8s.io` repository (v1.30).
* **Master Initialization:** Initialized the control plane using `kubeadm init` and configured `kubectl` access for the local user by managing `.kube/config`.
* **Networking:** Deployed **Flannel** as the Container Network Interface (CNI) to allow Pod-to-Pod communication.
* **Automated Joining:** Dynamically captured the join token from the master node and used `hostvars` to execute the join command on all worker nodes.

---

## Technical Workflow

### 1. Preparation (Parallel Phase)
- **Strategy:** `free`
- **Actions:** Disabling swap, adding GPG keys, and installing the K8s trinity: `kubelet`, `kubeadm`, and `kubectl`.

### 2. Control Plane Setup
- **Initialization:** `kubeadm init` with the Flannel-specific CIDR `10.244.0.0/16`.
- **Permissions:** Ensuring the master node is ready for management by the non-root user `rishav`.

### 3. Cluster Scaling
- **Data Sharing:** Captured the join command into a variable and shared it across the inventory using Ansible's `hostvars`.
- **Worker Integration:** Standardized the joining process to turn bare VMs into active K8s worker nodes.

---

## Infrastructure Logic
* **Modern Repository Management:** Used the 2026-compliant method of adding Kubernetes repositories using `keyrings` and the new `pkgs.k8s.io` endpoint.
* **Idempotency:** Included `ignore_errors: yes` for the initialization task to prevent the playbook from failing if the cluster is already initialized.
* **Dynamic Orchestration:** Instead of manually copying tokens, the playbook automates the discovery and distribution of the cluster join credentials.

---

## Verification Checklist
- [x] **Parallelism Test:** Observe the logs; verify that tasks on different nodes are finishing at different times (non-linear).
- [x] **Master Health:** Run `kubectl get nodes` on the master and verify the master node is `Ready`.
- [x] **Worker Connectivity:** Confirm that worker nodes appear in the node list after the join task.
- [x] **Network Plugin:** Verify that Flannel pods are running in the `kube-system` namespace.

---
**Status:** Completed ✅