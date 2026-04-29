# 39. Canary Deployment with Ansible & Nginx

## Project Objective
This module focuses on advanced release engineering. The goal is to implement a **Canary Deployment** strategy where a new version of an application is deployed to a single "Canary" node while the rest of the fleet remains on the "Stable" version. This is managed through Ansible's group-based logic and dynamic Nginx templating.

---

## Challenge Breakdown

### 39. Canary Rollout Strategy
A Canary deployment is a pattern for rolling out new versions of an application to a small subset of users as a localized test.
* **Group Isolation:** Using the GCP dynamic inventory, nodes are partitioned into `stable` and `canary` groups.
* **Targeted Updates:** Ansible logic ensures that only nodes within the specific group receive the `app_version` update.
* **Traffic Control:** The Nginx reverse proxy serves as the gateway. By updating the Canary node first, developers can verify real-world performance and logs before triggering the `serial` rollout to the 50-server stable fleet.

### Dynamic Content Management (Jinja2)
To clearly distinguish between deployment tiers, we utilized Jinja2 templates for the application frontend:
* **`index.html.j2`:** Dynamically renders the `app_version` (e.g., "Version 1.0" vs "Version 2.0 Canary") and the `node_status`.
* **Visual Validation:** This allows QA teams to immediately verify which version a specific server is running by hitting the public IP.

---

## Technical Workflow

### 1. Environment Segmentation
- **Logic:** The inventory plugin identifies nodes based on naming conventions (e.g., `ansible-node-01` as Canary).
- **Variables:** `web_servers.yml` defines the default stable state, which is then overridden for the Canary node during execution.

### 2. Validated Configuration Deployment
- **Nginx Config:** Deploys a hardened `nginx.conf` with built-in CIS compliance settings (SSL protocols, logging, and gzip).
- **Validation:** Uses `nginx -t` to ensure that any syntax errors in the Canary configuration do not break the web server.

### 3. Progressive Verification
- **TCP Check:** Confirms the service is listening on Port 80.
- **Health Endpoint:** Pings `/health` to ensure the Nginx engine is responding with a `200 OK`.
- **Status Check:** Uses the `uri` module with `until` and `retries` to wait for the application to fully initialize before proceeding.

---

## Infrastructure Logic
* **Risk Mitigation:** By using `serial: [1, 2, "20%"]`, the Canary node acts as the first batch. If the Canary fails the health check, the entire playbook stops, protecting the 49 other "Stable" servers from receiving a broken update.
* **Reverse Proxy Ready:** The Nginx configuration includes a dedicated `/health` location block that bypasses standard access logs to reduce noise during frequent monitoring pings.
* **CIS Integration:** SSH hardening and unused service removal are performed globally across both Stable and Canary tiers to maintain a consistent security posture.

---

## Verification Checklist
- [x] **Canary Isolation:** Verify that only the designated Canary node shows "Version 2.0" while others show "Version 1.0".
- [x] **Health Check:** Confirm `http://<canary-ip>/health` returns `OK`.
- [x] **Config Integrity:** Verify `nginx -t` passed on all nodes during the rollout.
- [x] **Security Audit:** Confirm security headers (`X-Frame-Options`, etc.) are present in the HTTP response of the Canary node.

---
**Status:** Canary Deployment Logic Implemented ✅