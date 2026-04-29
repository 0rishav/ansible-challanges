# 04, 05, 06 & 08. Core Configuration & User Management

## Project Overview
This module focuses on essential configuration management tasks using Ansible. It demonstrates how to handle file deployments, manage system users, utilize variables for dynamic configurations, and understand the critical differences between command execution modules.

---

## Challenge Breakdown

### 04. File Deployment (Copy Module)
The `copy` module is used to push local files to remote servers. This is essential for deploying static assets, configuration files, or maintenance pages.
* **Mechanism:** It computes a checksum to ensure the file is only copied if changes are detected, making the process idempotent.
* **Permissions:** Demonstrated how to enforce specific ownership (`www-data`) and file modes (`0644`) post-transfer.

### 05. Command vs. Shell: The Deep Dive
This challenge highlights the operational boundaries of Ansible's execution modules.
* **`command` Module:** The default, secure way to run binaries. It does not process shell-specific characters like `*`, `|`, or `>`.
* **`shell` Module:** Executed through `/bin/sh`. It was used here to handle complex logic, such as piping system info into a report file and using the `$(date)` environment variable.

### 06. Linux User Orchestration
Automating user management ensures consistent security policies across the fleet.
* **Implementation:** Created a dedicated `devops_internal` user.
* **Privileges:** Added the user to the `sudo` group and ensured a persistent `/bin/bash` environment.

### 08. Dynamic Configuration with Variables
Instead of hardcoding paths and names, we used `vars_files` to keep the logic clean and reusable.
* **Separation of Concerns:** Playbook contains the 'Logic', while `vars.yml` contains the 'Data'.
* **Flexibility:** Allows for easy environment switching (e.g., changing destination paths for Prod vs. Dev) without touching the main code.

---

## Infrastructure Details
* **Inventory:** Defined 2 GCP instances with specific SSH arguments to bypass strict host checking.
* **Variable Scope:** Utilized `vars_files` for centralized attribute management.
* **Handlers:** Integrated a notification system to restart services only when the `index.html` (Maintenance Page) is updated.

---

## Verification Checklist
- [x] **Web Access:** Verify custom HTML is served at `/var/www/html/index.html`.
- [x] **User Audit:** Confirm user exists using `getent passwd devops_internal`.
- [x] **Log Report:** Ensure `/tmp/system_report.txt` is generated with correct timestamps.
- [x] **Idempotency:** Re-run the playbook to ensure no "Changed" status for existing configurations.

---
**Status:** Completed ✅