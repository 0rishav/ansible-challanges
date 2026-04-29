# 21 & 22. Task Delegation and Selective Execution (Tags)

## Project Objective
This module introduces advanced workflow control techniques:
1. **Challenge 21:** Using `delegate_to` to execute specific tasks on a different host (usually the Control Node/Localhost) while still referencing managed node data.
2. **Challenge 22:** Implementing `tags` to run or skip specific parts of a playbook, saving time during testing or targeted maintenance.

---

## Challenge Breakdown

### 21. Task Delegation (`delegate_to`)
Standard Ansible tasks run on the target managed nodes. However, sometimes you need to perform an action on a central server or the master node itself.
* **Mechanism:** The `delegate_to: localhost` directive tells Ansible to run that specific task on the Control Node instead of the remote web server.
* **Use Case:** We captured the Nginx version from remote nodes and saved it into a centralized log file (`nginx_versions_log.txt`) located on the Master Node.
* **Context Preservation:** Even though the task runs locally, it still has access to `{{ inventory_hostname }}`, allowing it to log data specifically for each remote node.

### 22. Selective Execution (`tags`)
As playbooks grow, running the entire file for a minor change becomes inefficient.
* **Implementation:** Assigned the tag `restart_only` to the Nginx restart task.
* **Execution Control:** * To run only the tagged task: `ansible-playbook -i inventory.ini playbook.yml --tags "restart_only"`
    * To skip the tagged task: `ansible-playbook -i inventory.ini playbook.yml --skip-tags "restart_only"`

---

## Technical Workflow

### 1. Version Retrieval
- **Module:** `shell`
- **Logic:** Executed `nginx -v` on the remote web servers and registered the output into the variable `nginx_version`.

### 2. Centralized Logging
- **Module:** `lineinfile`
- **Delegation:** The task is delegated to `localhost`. 
- **Security:** Used `become: false` during delegation because the Control Node typically doesn't require sudo for local home-directory writes, and it's safer.

### 3. Service Management
- **Module:** `service`
- **Tagging:** Labeled as `restart_only` to allow administrators to bounce the service without re-running the installation or logging logic.

---

## Infrastructure Logic
* **Data Aggregation:** Delegation is the go-to method for creating reports or updating load balancer configurations during a deployment.
* **Operational Efficiency:** Tags allow for "surgical" automation, enabling quick fixes (like service restarts) in production without risking unintended changes from other tasks in the same playbook.

---

## Verification Checklist
- [x] **Local Log Audit:** Check `/home/rishav/.../nginx_versions_log.txt` on the Master Node. Verify it contains entries for both `node-01` and `node-02`.
- [x] **Tag Execution:** Run the playbook with `--tags "restart_only"` and verify that tasks 1, 2, and 3 are skipped.
- [x] **Registry Check:** Ensure `nginx_version.stdout` correctly captured the version string from the remote `shell` command.

---
**Status:** Completed ✅