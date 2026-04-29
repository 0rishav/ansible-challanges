# 42 & 44. Prometheus Monitoring and Auto-Healing Logic

## Project Overview
This module focuses on infrastructure observability and self-remediation:
1. **Challenge 42:** Setting up a centralized **Prometheus** monitoring stack to scrape metrics from multiple remote nodes via **Node Exporters**.
2. **Challenge 44:** Implementing **Auto-Healing** logic that detects service failures (crashes) and automatically triggers a restoration handler with built-in retry logic.

---

## 📂 Challenge Breakdown

### 42. Monitoring Stack (Prometheus + Node Exporters)
Observability is achieved by separating the metrics collection (Exporters) from the data aggregation (Prometheus Server).
* **Node Exporters:** Installed on all monitored nodes to expose hardware and OS-level metrics (CPU, memory, disk) on port `9100`.
* **Centralized Scrapping:** The Prometheus server is configured with a `static_configs` block that defines the targets. This allows the server to pull metrics from the entire fleet at 15-second intervals.

### 44. Auto-Healing Strategy
System reliability is enhanced by automating the response to service downtime.
* **Detection:** Used the `uri` module to perform a "deep" health check against the Prometheus `/-/healthy` endpoint.
* **Remediation:** If the service is unreachable (status code is not 200), the task fails its initial check and triggers the `Restart Prometheus` handler.
* **Retries & Backoff:** Implemented `until`, `retries`, and `delay`. This gives the service a window to recover or restart gracefully before the playbook reports a critical failure, effectively "healing" the service during the execution.

---

## Technical Workflow

### 1. Metric Exposure (The Agents)
- **Module:** `apt`
- **Action:** Deploys `prometheus-node-exporter` across the infrastructure. This is an idempotent task that ensures the agent is present and running.

### 2. Aggregator Configuration
- **Module:** `copy`
- **Logic:** Deploys the `prometheus.yml` configuration.
- **Trigger:** Uses `notify` to restart the Prometheus service only if the configuration targets or global scrape intervals are modified.

### 3. The Healing Loop
- **Module:** `uri`
- **Intelligence:** - `register`: Saves the result of the health check.
    - `until`: Continues the check until the condition (Status 200) is met.
    - `retries: 5`: Allows for 5 attempts, creating a robust detection mechanism that ignores temporary network blips.

---

## Infrastructure Logic
* **Centralization:** By configuring the scrape targets in one central `prometheus.yml`, we maintain a single source of truth for the monitoring landscape.
* **Proactive Maintenance:** The auto-healing task acts as a synthetic monitor. Instead of waiting for an external alert, the Ansible playbook verifies the service state during deployment and fixes it on the fly.
* **Handler Optimization:** Handlers ensure that the Prometheus service is not bounced unnecessarily—it only restarts if a config change is detected or if a health check fails.

---

## Verification Checklist
- [x] **Target Scrapping:** Access `http://<monitoring-server>:9090/targets` and verify all four IPs are listed as `UP`.
- [x] **Agent Availability:** Verify metrics are flowing by curling `http://<node-ip>:9100/metrics`.
- [x] **Auto-Healing Test:** Manually stop the Prometheus service (`systemctl stop prometheus`) and run the playbook. Verify that Ansible detects the "crash" and restarts the service.
- [x] **Retry Logic:** Verify that the playbook pauses and retries if the service takes a few seconds to initialize.

---
**Status:** Monitoring & Auto-Healing Implemented ✅