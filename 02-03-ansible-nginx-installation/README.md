# 02 & 03. Inventory vs Playbook & Nginx Installation

## Objective
This challenge covers two fundamental concepts:
1. Understanding the structural difference between an **Inventory** file and an **Ansible Playbook**.
2. Deploying a functional **Nginx Web Server** across multiple remote nodes using a playbook.

---

## 02. Conceptual Difference: Inventory vs. Playbook

| Feature | Inventory File (`inventory.ini`) | Ansible Playbook (`playbook.yml`) |
| :--- | :--- | :--- |
| **Purpose** | Defines **WHERE** the automation happens. | Defines **WHAT** automation happens. |
| **Content** | List of IP addresses, hostnames, and groups. | List of tasks, modules, and desired states. |
| **Format** | Usually INI or YAML. | Strictly YAML. |
| **Variables** | Stores connection info (SSH keys, users). | Stores application logic variables. |

---

## 03. Nginx Installation Playbook

### Inventory Configuration (`inventory.ini`)
```ini
[all_nodes]
node-01 ansible_host=34.46.14.237
node-02 ansible_host=35.193.108.247

[all_nodes:vars]
ansible_user=rishav
ansible_ssh_private_key_file=~/.ssh/id_rsa
ansible_ssh_common_args='-o StrictHostKeyChecking=no'