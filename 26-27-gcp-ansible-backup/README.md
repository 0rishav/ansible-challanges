# 26 & 27. Centralized Log Backups and Dynamic Cloud Inventory

## Project Objective
This module focuses on operational data management and cloud-native automation:
1. **Challenge 26:** Implementing a centralized backup strategy to pull logs from managed nodes to the Control Node using the `fetch` module.
2. **Challenge 27:** Automating infrastructure discovery using **Dynamic Inventory** plugins (GCP Compute), eliminating the need for manual IP management in static files.

---

## Challenge Breakdown

### 26. Centralized Backups (`fetch` module)
In a distributed system, logs are scattered. Centralizing them is vital for auditing and troubleshooting.
* **Mechanism:** Unlike the `copy` module (Local ➔ Remote), the `fetch` module works in reverse (Remote ➔ Local).
* **Directory Structure:** By setting `flat: no`, Ansible automatically creates a directory structure on the master node matching the inventory names (e.g., `./backups/node-01/var/log/syslog`).
* **Consistency:** This ensures that logs from multiple servers do not overwrite each other, maintaining a clear audit trail for each specific host.

### 27. Dynamic Inventory (GCP Compute Plugin)
Static inventory files (`inventory.ini`) become obsolete when dealing with auto-scaling cloud instances.
* **Automation:** Used the `google.cloud.gcp_compute` plugin to query the Google Cloud API in real-time.
* **Mechanism:** * **Projects & Zones:** Configured to scan specific GCP project IDs and zones for active VM instances.
    * **Host Composition:** Used the `compose` feature to dynamically map the instance's Public NAT IP to `ansible_host`.
    * **Result:** Ansible automatically "discovers" new servers as they are spun up in GCP, making the automation truly scalable.

---

## Technical Workflow

### 1. Log Aggregation
- **Source:** `/var/log/syslog` (Standard Linux system logs).
- **Destination:** A local `./backups/` directory on the Ansible Master.
- **Safety:** The `fetch` module ensures that the source file is only pulled if it exists, preventing task failure.

### 2. Cloud Inventory Setup (`gcp_compute.yaml`)
- **Authentication:** Set to `application` (Default Application Credentials).
- **Mapping:** * `ansible_user`: Hardcoded to `rishav`.
    * `ansible_ssh_private_key_file`: Points to the local identity file.
- **Filtering:** The plugin only fetches metadata for instances in the `us-central1-a` zone.

---

## Infrastructure Logic
* **Data Persistence:** Fetching logs to the master node allows for persistent storage even if the managed GCP instances are terminated (ephemeral infrastructure).
* **Source of Truth:** By using Dynamic Inventory, the Google Cloud Console becomes the "Source of Truth," ensuring Ansible never attempts to connect to decommissioned servers or misses newly created ones.

---

## Verification Checklist
- [x] **Fetch Validation:** Check the `./backups/` folder. Verify that sub-directories exist for every node in the inventory.
- [x] **Inventory Sync:** Run `ansible-inventory -i gcp_compute.yaml --list` to verify that GCP instances are being detected dynamically.
- [x] **Connection Test:** Execute an ad-hoc ping using the dynamic inventory: `ansible all -i gcp_compute.yaml -m ping`.
- [x] **Log Integrity:** Open a fetched syslog on the master node and verify it contains the recent logs from the remote instance.

---
**Status:** Completed ✅