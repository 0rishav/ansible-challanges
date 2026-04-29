# 41. HashiCorp Vault Cluster with Raft Storage

## Project Objective
The objective of this challenge is to deploy a production-grade, highly available **HashiCorp Vault Cluster**. Instead of relying on external storage (like Consul), this setup utilizes Vault's native **Raft Integrated Storage**, allowing the cluster to manage its own consensus and data replication across multiple nodes.

---

## 📂 Challenge Breakdown

### Multi-Node Vault Orchestration
Deploying a secrets management cluster requires precise network and storage configuration to ensure data consistency.
* **Integrated Raft Storage:** Configured Vault to use the Raft backend, which simplifies architecture by removing the need for a separate storage cluster.
* **Automated Peer Discovery:** Implemented a dynamic Jinja2 loop in the configuration template that automatically generates `retry_join` blocks. This allows new nodes to discover and join existing leaders in the `vault_cluster` group without manual intervention.
* **Cluster Communication:** Configured two distinct listener ports:
    * `8200`: For Client API and UI traffic.
    * `8201`: For internal cluster-to-cluster gossip and replication.

### Dynamic Configuration (`vault.hcl.j2`)
The HCL template uses complex Jinja2 logic to handle node-specific identity:
* **`node_id`:** Uses the `inventory_hostname` to uniquely identify each member of the Raft quorum.
* **Join Logic:** The template iterates through all hosts in the `vault_cluster` group and adds their IPs as `leader_api_addr`, excluding the current host's own IP to avoid self-referencing loops.

---

## Technical Workflow

### 1. Repository & Package Management
- **Source:** Added the official HashiCorp Linux repository and GPG key.
- **Dependencies:** Installed `unzip` and `coreutils` to ensure the Vault binary and its underlying file system operations function correctly.

### 2. File System Preparation
- **Data Path:** Created `/opt/vault/data` with strict `0750` permissions.
- **Ownership:** Assigned all Vault-related paths to the `vault` system user and group to adhere to the principle of least privilege.

### 3. Service Lifecycle
- **Systemd Integration:** Enabled and restarted the `vault` service.
- **Configuration Validation:** Deployed the rendered `vault.hcl` to `/etc/vault.d/`, ensuring the service points to the correct network interfaces and storage paths.

---

## Infrastructure Logic
* **High Availability (HA):** By defining `api_addr` and `cluster_addr` using the node's `ansible_host`, the cluster is prepared for HA redirection and request forwarding.
* **UI Activation:** Enabled the Vault Web UI (`ui = true`) to allow administrators to manage secrets and unseal the vault via a browser.
* **Security Note:** In this deployment, `tls_disable = "true"` is used for development/lab clarity. In a production environment, this would be set to `false` with valid certificates.

---

## Verification Checklist
- [x] **Service Status:** Run `systemctl status vault` on all nodes to ensure they are active.
- [x] **Cluster Initialization:** Run `vault operator init` on the first node to generate unseal keys and the initial root token.
- [x] **Raft Membership:** After unsealing and joining, run `vault operator raft list-peers` to verify all nodes are visible in the quorum.
- [x] **UI Accessibility:** Navigate to `http://<node-ip>:8200/ui` and verify the Vault login screen appears.
- [x] **Join Automation:** Check `/etc/vault.d/vault.hcl` on each node to ensure the `retry_join` list correctly includes all other cluster members.

---
**Status:** HashiCorp Vault Cluster Deployed ✅