# 13 & 14. Rolling Updates and Iterative User Management

## Project Objective
This module focuses on high-availability deployment strategies and efficient resource management. The goal is to perform a **Zero-Downtime Rolling Update** for a web server fleet and use **Loops** to automate repetitive system administration tasks like bulk user creation.

---

## Challenge Breakdown

### 13. Zero-Downtime Rolling Update (`serial: 1`)
Managing updates across a cluster without taking the entire service offline is a critical DevOps skill. 
* **The `serial` Keyword:** By setting `serial: 1`, Ansible is instructed to manage only one server at a time. It completes the entire play on one host before moving to the next.
* **Health Validation:** Integrated the `wait_for` module to ensure Port 80 is active and responding before Ansible considers the task "finished" and moves to the next server. 
* **Outcome:** This "one-by-one" approach ensures that even during an update, the remaining servers in the `web_servers` group continue to handle live traffic.

### 14. Bulk User Provisioning (`with_items`)
Hardcoding individual tasks for every user is inefficient and prone to error. This challenge demonstrates the use of **Standard Loops**.
* **Iteration Logic:** Used the `with_items` loop to pass a list of usernames (`rishav_admin`, `rishav_dev`, `tester_user`) into a single `user` task.
* **Configuration Consistency:** Every user created via the loop is automatically assigned to the `sudo` group and given a persistent `/bin/bash` shell environment, ensuring consistent security profiles across all accounts.

---

## Technical Implementation

### 1. Rolling Update Workflow
- **Update:** Fetches the `latest` version of Nginx from the repository.
- **Restart:** Cycles the service to apply changes.
- **Verification:** Pauses the execution for up to 30 seconds until the local port 80 is verified as `started`.

### 2. Iterative User Creation
- **Module:** `ansible.builtin.user`
- **Loop Variable:** `{{ item }}` dynamically replaces the user name during each iteration of the loop.
- **Group Management:** Used `append: yes` to ensure existing group memberships are not overwritten when adding users to the `sudo` group.

---

## Infrastructure Logic
* **Fault Tolerance:** The `serial` strategy combined with `wait_for` prevents a "cascading failure" where a bad update might otherwise kill the entire fleet simultaneously.
* **Idempotency:** The user creation task is idempotent; if the users already exist, Ansible will report "OK" and make no changes, ensuring the system state remains stable.

---

## Verification Checklist
- [x] **Zero Downtime:** Verify that at least one server remained accessible while others were being updated.
- [x] **Version Check:** Confirm Nginx is running the `latest` version across all nodes.
- [x] **User Audit:** Run `cat /etc/passwd | grep rishav` to verify all three users were created successfully.
- [x] **Privilege Test:** Ensure the newly created users have `sudo` access by checking `/etc/group`.

---
**Status:** Completed ✅