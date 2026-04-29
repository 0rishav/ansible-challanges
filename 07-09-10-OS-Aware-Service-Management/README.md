# 07, 09 & 10. Service Management, Conditional Logic, and Host Grouping

## Project Objective
This module demonstrates the precision of Ansible in handling diverse environments. It focuses on managing system services, implementing OS-level safeguards using conditional logic, and targeting specific infrastructure subsets through inventory grouping.

---

## Challenge Breakdown

### 07. Service Lifecycle Management (`service` module)
The objective was to manage the state and boot-persistence of the Apache web server.
* **State Management:** Used `state: started` to ensure the service is actively running.
* **Boot Persistence:** Used `enabled: yes` to ensure Apache automatically starts after a system reboot, which is critical for high-availability production environments.

### 09. Conditional Execution (`when` statement)
This challenge introduces intelligence into the automation workflow by preventing execution errors on incompatible systems.
* **OS-Family Check:** Implemented a safety gate using `ansible_distribution == "Ubuntu"`. 
* **Mechanism:** Ansible gathers "Facts" before execution. The playbook evaluates these facts in real-time, skipping the Apache installation if the target host is running a different distribution (like CentOS or Debian), thus ensuring environment-specific compatibility.

### 10. Targeted Orchestration (Inventory Grouping)
Instead of running tasks globally on `all`, this challenge demonstrates how to isolate workloads.
* **Grouping:** Defined a specific `[web_servers]` group in the inventory.
* **Scope:** By setting `hosts: web_servers` in the playbook, we ensure that database nodes or monitoring nodes are not accidentally cluttered with web server packages.

---

## Infrastructure Logic
* **Inventory Scoping:** Specifically targeted nodes belonging to the `web_servers` group to maintain a clean separation of concerns.
* **Handler Integration:** Linked the installation task to a `Restart Apache2` handler. This ensures that the service is only cycled if the initial installation or a configuration change actually occurs, adhering to idempotency principles.
* **Privilege Escalation:** Utilized `become: yes` to perform system-level changes (apt installation and service control) requiring root authority.

---

## Verification Checklist
- [x] **Distribution Validation:** Confirm that the task was executed on Ubuntu nodes and successfully skipped on non-Ubuntu nodes.
- [x] **Service Status:** Verify Apache is running using `systemctl is-active apache2`.
- [x] **Persistence Check:** Verify Apache is enabled for boot using `systemctl is-enabled apache2`.
- [x] **Group Isolation:** Ensure no other host groups (outside of `web_servers`) were affected by the execution.

---
**Status:** Completed ✅