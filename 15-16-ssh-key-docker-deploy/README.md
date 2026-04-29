# 15 & 16. Docker Orchestration and SSH Key Management

## Project Objective
The goal of this module is to automate the transformation of a bare-metal/VM environment into a container-ready host. It focuses on the secure distribution of SSH credentials for passwordless management and the full installation and deployment of Docker containers using Ansible.

---

## Challenge Breakdown

### 15. Docker Engine Deployment & Containerization
This challenge involves the multi-step process of installing the Docker Engine and orchestrating a containerized application.
* **Prerequisites:** Installed essential system packages (`apt-transport-https`, `ca-certificates`, etc.) and the `python3-docker` library required for Ansible to communicate with the Docker API.
* **Repository Management:** Securely added the official Docker GPG key and the stable repository for the target distribution.
* **Orchestration:** * Pulled the official **Nginx** image from Docker Hub.
    * Deployed a running container named `my-nginx-container`.
    * **Port Mapping:** Exposed the container's internal port `80` to the host's port `8080`.
* **Post-Installation:** Added the user to the `docker` group and used `meta: reset_connection` to ensure group privileges are applied immediately without a manual logout/login.

### 16. Centralized SSH Key Distribution
Manual SSH key distribution is inefficient and insecure for large fleets. This challenge automates the "Trust" relationship between the control node and the managed hosts.
* **Mechanism:** Used the `authorized_key` module combined with the `lookup` plugin. 
* **Logic:** The playbook reads your local public key (`~/.ssh/id_rsa.pub`) and pushes it to the specific user (`rishav`) on all remote servers.
* **Security:** This ensures passwordless authentication, which is a prerequisite for secure, automated CI/CD pipelines.

---

## Technical Workflow

### 1. Security & Access
- **Module:** `authorized_key`
- **Action:** Syncs local identity to remote `.ssh/authorized_keys`.

### 2. Docker Installation
- **GPG & Repo:** Ensures package integrity from the official Docker source.
- **Engine:** Installs `docker-ce` and ensures the daemon is `started` and `enabled` on boot.

### 3. Container Lifecycle
- **Module:** `docker_container`
- **State:** `started` ensures the container is up and running.
- **Mapping:** Directs traffic from `http://<server-ip>:8080` to the Nginx service.

---

## Infrastructure Logic
* **Abstraction:** The playbook abstracts complex Docker CLI commands into declarative YAML, ensuring that the Docker environment is identical across all nodes in the `web_servers` group.
* **Connectivity:** By resetting the connection after modifying user groups, Ansible ensures that subsequent tasks requiring docker group permissions (like running containers) do not fail due to cached session tokens.

---

## Verification Checklist
- [x] **SSH Access:** Verify you can login to remote nodes without a password (`ssh rishav@<ip>`).
- [x] **Docker Status:** Run `docker --version` and `systemctl status docker` to verify installation.
- [x] **Container Audit:** Run `docker ps` to see the `my-nginx-container` running.
- [x] **Web Access:** Visit `http://<server-ip>:8080` to see the Nginx welcome page.
- [x] **Permissions:** Verify the user can run `docker ps` without using `sudo`.

---
**Status:** Completed ✅