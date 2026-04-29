# 40. ELK Stack Deployment (Elasticsearch & Kibana)

## Project Objective
The goal of this module is to deploy a robust centralized logging and visualization solution. This involves configuring an **Elasticsearch** cluster as the backend data store and **Kibana** as the frontend dashboard, ensuring they are optimized for performance and properly interconnected across a distributed network.

---

## 📂 Challenge Breakdown

### Elasticsearch Cluster Setup
Elasticsearch requires specific OS-level tuning and Java dependencies to run effectively at scale.
* **OS Tuning:** Automated the adjustment of `vm.max_map_count` via the `sysctl` module. This is critical for Elasticsearch to handle a large number of memory-mapped files without crashing.
* **GPG & Repo Management:** Implemented the modern `keyrings` approach for the Elastic 8.x repository to ensure secure package installation.
* **Nuclear Config Strategy:** To prevent fragmented or invalid YAML files, the playbook replaces the entire `elasticsearch.yml` with a validated configuration that disables X-Pack security for simplified internal cluster testing.

### Kibana Dashboard Deployment
Kibana acts as the window into the Elasticsearch data.
* **Dynamic Interconnect:** Instead of hardcoding IPs, the Kibana configuration utilizes `hostvars`. It dynamically retrieves the IP address of the first node in the `elasticsearch_nodes` group to populate the `elasticsearch.hosts` setting.
* **Accessibility:** Configured `server.host: "0.0.0.0"` to allow external access to the dashboard via port `5601`.

---

## Technical Workflow

### 1. Java Runtime & Dependencies
- **Requirement:** Installed `openjdk-17-jdk` as the mandatory runtime for the Elastic stack.
- **Verification:** Ensures the environment is ready before attempting to install the engine.

### 2. Resource Optimization
- **JVM Heap Sizing:** Deployed a dedicated memory options file to `/etc/elasticsearch/jvm.options.d/`.
- **Constraint:** Set `-Xms1g` and `-Xmx1g` to ensure a consistent memory footprint and prevent the JVM from constantly resizing its heap.

### 3. Permissions & Lifecycle
- **Ownership:** Recursively enforced `elasticsearch:elasticsearch` ownership over data and log directories to prevent startup failures.
- **Service Management:** Used `systemd` with `daemon_reload: yes` to ensure the background services pick up all environment and configuration changes.

---

## Infrastructure Logic
* **Host Awareness:** The setup recognizes that Elasticsearch and Kibana often run on different nodes. The use of Ansible's inventory groups ensures the right software goes to the right server.
* **Security Context:** For this specific challenge, security features (SSL/Enrollment) were disabled (`xpack.security.enabled: false`) to focus on core connectivity and data flow orchestration.
* **Persistence:** Services are `enabled` to ensure the logging stack automatically recovers after a system reboot.

---

## Verification Checklist
- [x] **Memory Map:** Verify `sysctl vm.max_map_count` returns `262144` on the Elasticsearch node.
- [x] **Elasticsearch Health:** Run `curl -X GET "http://localhost:9200"` and verify the cluster name `social-app-cluster` is returned.
- [x] **Kibana Connectivity:** Confirm Kibana can reach Elasticsearch by checking the status page or the logs in `/var/log/kibana/`.
- [x] **UI Access:** Open `http://<kibana-ip>:5601` in a browser to access the management dashboard.

---
**Status:** ELK Stack (Elasticsearch & Kibana) Deployed ✅