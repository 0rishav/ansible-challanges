# 11, 12 & 24. Multi-Tier LAMP Stack & Role-Based Orchestration

## Project Objective
This module marks the shift from flat playbooks to a modular **Role-Based Architecture**. The goal is to deploy a complete **LAMP Stack** (Linux, Apache, MySQL, PHP) across a distributed environment while enforcing network security through automated firewall configurations.

---

## Challenge Breakdown

### 11. Full LAMP Stack Deployment
Automated the provisioning of the four essential pillars of web development:
* **Linux:** The base OS environment (Ubuntu).
* **Apache:** The web server to handle HTTP requests.
* **MySQL:** The relational database for persistent data storage.
* **PHP:** The server-side scripting engine to connect the web server to the database.

### 12. Modular Role-Based Organization
Instead of a single monolithic file, the deployment is organized into reusable **Ansible Roles**. This ensures "Don't Repeat Yourself" (DRY) principles and allows for independent scaling of tiers.
* **`security` Role:** Handles system-wide hardening and firewall rules.
* **`webserver` Role:** Manages Apache and PHP installation/configuration.
* **`database` Role:** Handles MySQL installation, database creation, and user permissions.

### 24. Firewall Configuration (`ufw`)
Integrated security as a first-class citizen in the deployment pipeline.
* **Rule Enforcement:** Automated the configuration of the Uncomplicated Firewall (UFW).
* **Policy:** Configured to allow traffic only on essential ports:
    * `80/tcp` (HTTP) & `443/tcp` (HTTPS) for the Web Tier.
    * `3306/tcp` (MySQL) specifically for requests originating from the Web Tier.
    * `22/tcp` (SSH) for management access.

---

## Architecture Design
The deployment is split into two distinct tiers to mimic a production-grade environment:

### 1. Web Tier (`web_Servers`)
- Runs the **Security** role to lock down the OS.
- Runs the **Webserver** role to serve the application and process PHP.

### 2. Database Tier (`db_Servers`)
- Runs the **Database** role to manage the MySQL backend.
- Isolated from public web traffic, accepting connections only from the Web Tier.

---

## Infrastructure Logic
* **Separation of Concerns:** By assigning different roles to different host groups, we ensure that the database server remains lean (no web packages) and the web server remains secure (no database engine).
* **Privilege Escalation:** `become: yes` is applied at the play level to allow all tasks within the roles to execute with root privileges.
* **Maintainability:** Changes to the database configuration only require updates within the `roles/database/` directory, without risking the stability of the web tier.

---

## Verification Checklist
- [x] **Role Execution:** Confirm that roles were applied to their respective host groups correctly.
- [x] **LAMP Functionality:** Verify PHP processing by checking the output of a `phpinfo()` page.
- [x] **Database Connectivity:** Ensure the Web Tier can successfully authenticate and query the Database Tier.
- [x] **Security Audit:** Run `ufw status` to verify that only the intended ports are open and all other traffic is denied.

---
**Status:** Completed ✅