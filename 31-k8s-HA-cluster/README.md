# 31. High-Availability (HA) Kubernetes Cluster Orchestration

## Project Objective
The final and most complex challenge involves building a **Full HA Kubernetes Cluster**. This architecture ensures that the cluster remains operational even if a master node fails, by utilizing multiple control plane nodes and an external load balancer to manage the API server traffic.

---

## Challenge Breakdown

### Phase 1: Common Infrastructure (`common` role)
Before cluster-specific tasks, all nodes (Masters, Workers, and LB) must be synchronized.
* **Environment Prep:** Disabling swap, installing container runtimes (containerd/Docker), and configuring kernel modules like `br_netfilter` for cluster networking.
* **Tooling:** Standardizing `kubeadm`, `kubelet`, and `kubectl` across the fleet.

### Phase 2: External Load Balancing (`loadbalancer` role)
A critical component for HA. The Load Balancer (HAProxy/Nginx) provides a single Virtual IP (VIP) or DNS entry for the API server.
* **Traffic Routing:** All `kubectl` commands and worker join requests are directed to the LB, which then distributes traffic to the available healthy Master nodes.

### Phase 3: Multi-Master Initialization (`master` role)
Unlike a standard setup, the first master is initialized with the `--control-plane-endpoint` flag pointing to the Load Balancer.
* **Certificate Sharing:** For HA, encryption keys and certificates are securely distributed from the first master to subsequent control plane nodes to maintain a unified identity.

### Phase 4: Worker Scaling (`worker` role)
Worker nodes are joined to the cluster by pointing to the Load Balancer's address. This ensures that even if one master node goes down, the workers remain connected to the control plane through the remaining masters.

### Phase 5: Cluster Networking (`network` role)
Finalizing the internal cluster communication.
* **CNI Deployment:** Installing a Pod Network (like Calico or Flannel) to enable cross-node Pod communication and service routing.

---

## Architecture Design
The deployment is structured into a logical multi-tier hierarchy:

| Tier | Role | Responsibility |
| :--- | :--- | :--- |
| **Load Balancer** | `loadbalancer` | High-availability entry point for the K8s API. |
| **Control Plane** | `master` | Multi-node management, etcd storage, and scheduling. |
| **Data Plane** | `worker` | Hosting application containers (Pods). |

---

## Infrastructure Logic
* **Modularity:** By using roles (`common`, `master`, `worker`, etc.), the playbook is highly maintainable. You can add more worker nodes or another master simply by updating the inventory.
* **Fault Tolerance:** This setup eliminates the "Single Point of Failure" (SPOF) common in basic K8s labs.
* **Scalability:** The `common` role ensures that new nodes are provisioned identically, reducing "configuration drift."

---

## Verification Checklist
- [x] **API Availability:** Verify `kubectl get nodes` works while pointing to the Load Balancer IP.
- [x] **Redundancy Test:** Power off one Master node and verify that `kubectl` commands still function via the remaining masters.
- [x] **Node Status:** Confirm all Masters and Workers are in the `Ready` state.
- [x] **Network Health:** Deploy a test Nginx deployment and verify Pods can communicate across different worker nodes.

---
**Status:** High-Availability Cluster Successfully Deployed ✅