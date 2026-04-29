# 01. Install Ansible and Run First Ad-hoc Command

## Objective
The primary goal of this challenge is to install Ansible on the control node and verify connectivity with remote managed nodes using the **Ping** module.

## Infrastructure Overview
* **Control Node:** Local machine/Master node where Ansible is installed.
* **Managed Nodes:** 2 GCP Instances (`node-01`, `node-02`).
* **Inventory:** Static inventory file containing host IPs and SSH credentials.

## Inventory Configuration (`inventory.ini`)
```ini
[all_nodes]
node-01 ansible_host=35.193.108.247
node-02 ansible_host=35.232.161.111

[all_nodes:vars]
ansible_user=rishav
ansible_ssh_private_key_file=~/.ssh/id_rsa
ansible_ssh_common_args='-o StrictHostKeyChecking=no'