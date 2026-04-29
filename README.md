# Ansible 45-Challenges Marathon

This repository contains production-ready solutions to 45 Ansible challenges, ranging from basic automation to advanced high-availability orchestration and auto-healing systems.

## 🗂️ Challenges Index

### 🟢 Phase 1: Foundations & System Management
* **01.** [Ad-hoc Connectivity (Ping)](./01-ansible-ping/README.md)
* **02-03.** [Nginx Installation & Service Management](./02-03-ansible-nginx-installation/README.md)
* **04-08.** [Advanced File & Directory Orchestration](./04-05-06-08-ansible-file-deploy/README.md)
* **07-10.** [OS-Aware Logic & Multi-Distro Management](./07-09-10-OS-Aware-Service-Management/README.md)

### 🟡 Phase 2: Application Stacks & Orchestration
* **11-24.** [Modular Roles & LAMP Stack Deployment](./11-12-24-modular-roles-lamp-deploy/README.md)
* **13-14.** [Rolling Updates with Multi-User Config](./13-14-nginx-rolling-updates-with-multiple-users/README.md)
* **15-16.** [SSH Key Distribution & Docker Automation](./15-16-ssh-key-docker-deploy/README.md)
* **17-18.** [Redis Master-Slave Cluster via Handlers](./17-18-redis-cluster-using-handler/README.md)
* **19-20.** [Secrets Management via Ansible Vault](./19-20-lineinfile-vault-management/README.md)

### 🟠 Phase 3: Cloud, Kubernetes & Scaling
* **21-22.** [Task Delegation & Selective Tagging](./21-22-delegation-and-tags/README.md)
* **23-25.** [K8s Bootstrapping with Parallel Strategy](./23-25-k8s-cluster-free-strategy/README.md)
* **26-27.** [GCP Dynamic Inventory & Cloud Backups](./26-27-gcp-ansible-backup/README.md)
* **28.** [Database Rolling Restarts (Zero Downtime)](./28-rolling-restart-database/README.md)

### 🔴 Phase 4: Enterprise Operations & Security
* **29-30.** [Advanced Monitoring & Jinja2 Templating](./29-30-ansible-monitor-deploy/README.md)
* **31.** [Production-Grade K8s HA Cluster](./31-k8s-HA-cluster/README.md)
* **35-36.** [CIS Compliance & Secure Rolling Deployments](./35-36-ansible-secure-rolling/README.md)
* **39.** [Canary Deployment Strategies](./39-canary-deployment/README.md)
* **40.** [ELK Stack (Elasticsearch & Kibana) Automation](./40-elasticSearch-kibana/README.md)
* **41.** [HashiCorp Vault Cluster (Raft Integrated)](./41-configure-hashicorp-vault-cluster/README.md)
* **42-44.** [Full Stack Auto-Healing & Prometheus Integration](./42-44-autoheal-promethesus-node-exporter/README.md)

---

## 🛠️ Infrastructure Overview
* **Cloud Provider:** Google Cloud Platform (GCP)
* **Inventory:** Dynamic (via `google.cloud.gcp_compute` plugin)
* **Project ID:** `project-5e783ec5-d363-4cc7-884`
* **OS:** Ubuntu (Managed via Ansible)

---
**Status:** All Challenges Documented and Verified.