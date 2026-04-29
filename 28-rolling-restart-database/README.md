# 28. MySQL Replication and Rolling Cluster Management

## Project Objective
The final module demonstrates the orchestration of a stateful **MySQL Master-Slave Cluster**. It focuses on the precise sequencing required for database replication and the implementation of a **Rolling Restart** (`serial: 1`) to maintain cluster health without simultaneous downtime.

---

## 📂 Challenge Breakdown

### 28. Rolling Restart and Sequential Execution (`serial: 1`)
In a database environment, restarting all nodes at once leads to data corruption or complete application failure.
* **Mechanism:** The `serial: 1` directive ensures that Ansible completes the entire lifecycle—installation, configuration, and service restart—on one host before even touching the second.
* **Strategic Benefit:** This allows the Master to be fully operational and ready to accept connections before the Slave begins its handshake process, preventing replication timeout errors.

### MySQL Master-Slave Handshake
A multi-step replication workflow was automated to replace complex manual setup:
1. **Dynamic Configuration:** Used `lineinfile` with logical loops to assign unique `server-id` values based on the hostname (`node-0` vs `node-1`) and enabled binary logging (`log_bin`).
2. **Identity Management:** Automated the creation of a dedicated `repl_user` on the Master with specific `REPLICATION SLAVE` privileges.
3. **Metadata Capture:** Used the `mysql_replication` module with `mode: getprimary` to capture the Master’s current Binary Log file name and Position.
4. **Automated Handshake:** Passed the captured coordinates from the Master to the Slave using `hostvars`, ensuring the Slave knows exactly where to start synchronized data tracking.

---

## Technical Workflow

### 1. Provisioning & Networking
- **Dependencies:** Installed `mysql-server` and `python3-pymysql` (required for Ansible's MySQL modules).
- **Binding:** Modified `bind-address` to `0.0.0.0` to allow cross-node communication between the Master and Slave.

### 2. The Replication Handshake
- **Master Task:** Generates binary log coordinates.
- **Slave Task:** Executes `changeprimary` using the Master's IP and the dynamically retrieved `master_log_file` and `master_log_pos`.

### 3. Verification & Validation
- **Health Check:** Used a shell-based grep to verify `Slave_IO_Running` and `Slave_SQL_Running` are both `Yes`.
- **Fail-Fast Logic:** Implemented `failed_when` to immediately alert the administrator if the replication thread fails to start.

---

## Infrastructure Logic
* **State Preservation:** By stopping the replica IO thread before changing the primary configuration, we ensure the Slave's internal state remains clean during the transition.
* **Socket Authentication:** Utilized `login_unix_socket` for administrative tasks, allowing Ansible to manage MySQL via the local system socket without requiring hardcoded root passwords in the playbook.
* **Group-Based Logic:** Leveraged the `groups` defined in the dynamic GCP inventory to automatically apply Master roles to `node-0` and Slave roles to `node-1`.

---

## Verification Checklist
- [x] **Master Log Check:** Run `SHOW MASTER STATUS;` on `node-0` and verify it matches the registered variables.
- [x] **Slave Sync:** Verify `SHOW SLAVE STATUS\G` on `node-1` shows no errors and a `Seconds_Behind_Master` of `0`.
- [x] **Data Integrity:** Create a test database on the Master and confirm it appears instantly on the Slave.
- [x] **Serial Integrity:** Verify in the Ansible logs that `node-0` reached the "Final Check" before `node-1` started the "Base Installation".

---
**Status:** All 28 Challenges Completed ✅