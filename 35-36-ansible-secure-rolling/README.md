# 35 & 36. Zero-Downtime Rollouts and CIS Compliance

## Project Overview
This module demonstrates high-scale infrastructure management. It focuses on executing a configuration deployment across a 50-server fleet without service interruption and enforcing industry-standard **CIS (Center for Internet Security) Benchmarks**.

---

## 📂 Challenge Breakdown

### 35. Zero-Downtime Rolling Deployment (`serial`)
Managing 50+ servers requires a staggered approach to prevent site-wide outages.
* **Batch Strategy `[1, 2, "20%"]`:**
    * **Canary (1):** Updates the first server to verify the config in production.
    * **Pilot (2):** Updates the next two servers to ensure stability.
    * **Scale (20%):** Updates the remainder in batches of 10 servers (20% of 50).
* **Pre-Flight Validation:** Used `validate: 'nginx -t -c %s'`. This ensures that if the new configuration has a syntax error, it is **never** applied, and the task fails safely before the restart.

### 🛡️ 36. CIS Benchmark Hardening
Security compliance is automated to minimize the attack surface of each node:
* **Service Purging:** Automatically removes insecure legacy protocols like `telnet`, `rsh-client`, and `talk`.
* **SSH Hardening:** Configures `MaxAuthTries` to 3 (preventing brute-force) and `ClientAliveInterval` to 300 seconds (auto-terminating idle sessions).
* **Network Security:** Injects mandatory security headers via Nginx templates to mitigate XSS and Clickjacking attacks.

---

## Technical Workflow

### 1. Security Compliance Phase
- **Modules:** `apt`, `lineinfile`
- **Action:** Removes forbidden packages and enforces strict SSH policies.
- **Trigger:** Reboots the SSH daemon only if changes were made using **Handlers**.

### 2. Configuration & Validation Phase
- **Module:** `template`
- **Safety Check:** The `nginx -t` command validates the generated config before deployment.
- **Restart Logic:** Nginx is only restarted if the configuration file has changed (`nginx_config.changed`).

### 3. Multi-Layer Health Check
- **TCP Layer:** Uses `wait_for` to confirm Port 80 is listening.
- **Application Layer:** Uses `uri` to ping the `/health` endpoint.
- **Retry Logic:** The playbook will retry the health check 3 times before declaring a batch failure.

---

## Infrastructure Logic
* **Dynamic Scoping:** Targets the `web_servers` group dynamically via the GCP inventory plugin.
* **Batch Control:** The `serial` keyword prevents a "cascading failure" by stopping the rollout if a health check fails in any batch.
* **Idempotency:** Re-running the playbook ensures all 50 servers remain in compliance without performing unnecessary restarts.

---

## Verification Checklist
- [x] **Batch Execution:** Verify the rollout followed the 1 -> 2 -> 10 sequence.
- [x] **Security Audit:** Confirm `telnet` is absent and `sshd_config` has the correct timeout values.
- [x] **Health Check:** Confirm all 50 nodes returned an `HTTP 200` status at the `/health` endpoint.
- [x] **Validation Guard:** Test a bad config deployment and ensure Ansible caught the error before restarting Nginx.

---
**Status:** Enterprise Deployment & Hardening Completed ✅