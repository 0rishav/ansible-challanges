# 29 & 30. Jinja2 Templating and Monitoring Stack Deployment

## Project Objective
This module focuses on infrastructure flexibility and system observability:
1. **Challenge 29:** Using **Jinja2 Templates** to deploy dynamic Nginx configurations that adapt based on playbook variables.
2. **Challenge 30:** Deploying **Node Exporter** to expose system-level metrics, integrated with Nginx via a reverse proxy for centralized access.

---

## 📂 Challenge Breakdown

### 29. Dynamic Nginx Configuration (Jinja2)
Static configuration files are difficult to manage across different environments. Jinja2 allows us to inject logic and variables into config files.
* **Variable Injection:** Used `{{ http_port }}` and `{{ domain_name }}` to dynamically define the server's listening port and hostname.
* **Filter Usage:** Implemented the `default(80)` filter to ensure the web server has a fallback port if the variable is undefined.
* **Reverse Proxy Logic:** Configured Nginx to proxy requests from `/metrics` to the local Node Exporter service, allowing monitoring data to be accessed via the standard web port.

### 30. Monitoring Infrastructure (Node Exporter)
Observability is a core DevOps requirement. Node Exporter collects hardware and OS-level metrics (CPU, Memory, Disk) for Prometheus.
* **Error Resilience:** Implemented a "fallback" installation strategy using `ignore_errors` and `register`. If the package name `prometheus-node-exporter` fails, the playbook automatically attempts to install under the alternative name `node-exporter`.
* **Health Validation:** Used the `uri` module to perform an automated HTTP check against `http://localhost:9100/metrics`. This confirms the service is not just "started" but actually serving data before finishing the play.

---

## Configuration Details

### Jinja2 Template (`nginx.conf.j2`)
```nginx
server {
    listen {{ http_port | default(80) }};
    server_name {{ domain_name }};

    location / {
        root /var/www/html;
        index index.html;
    }

    location /metrics {
        proxy_pass http://localhost:9100/metrics;
    }
}