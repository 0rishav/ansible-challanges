# 17 & 18. Service Handlers and Redis Master-Slave Orchestration

## Project Objective
This module focuses on optimizing automation performance and deploying distributed data systems. The primary goals are:
1. **Challenge 17:** Implementing **Handlers** to ensure services are only restarted when configuration changes occur (Idempotency optimization).
2. **Challenge 18:** Orchestrating a **Redis Master-Slave** replication setup across multiple nodes using dynamic templates.

---

## Challenge Breakdown

### 17. Intelligent Restarts (Ansible Handlers)
Restarting services unnecessarily can lead to downtime or performance dips. 
* **Mechanism:** The `notify` keyword triggers a `handler` only if the preceding task (e.g., `template` or `copy`) reports a **Changed** status.
* **Benefit:** If the configuration file on the server already matches the source, Ansible makes no changes and the handler is skipped, ensuring maximum uptime.

### 18. Redis Master-Slave Deployment
We deployed a high-availability caching layer by differentiating node roles within the cluster.
* **Master Node (`node-01`):** Configured to accept read/write traffic.
* **Slave/Replica Node (`node-02`):** Configured with the `replicaof` directive to synchronize data from the Master's IP (`34.28.196.161`).
* **Dynamic Templating:** Used Jinja2 templates (`.j2`) to manage the `redis.conf` file, allowing for role-specific settings while keeping the playbook clean.

---

## Configuration Details

### 📄 Redis Master Config Snippet
```conf
bind 0.0.0.0
protected-mode no
port 6379

```

### Redis Slave Config Snippet
```conf
bind 0.0.0.0
protected-mode no
port 6379
replicaof 34.28.196.161 6379