# 19 & 20. Dynamic File Modification and Secrets Management (Vault)

## Project Objective
This module focuses on the secure handling of sensitive information and the dynamic editing of configuration files.
1. **Challenge 19:** Using the `lineinfile` module to add or modify specific lines in a configuration file without overwriting the entire file.
2. **Challenge 20:** Implementing **Ansible Vault** to encrypt sensitive data like MySQL passwords, ensuring they are never stored in plain text.

---

## Challenge Breakdown

### 19. Surgical File Editing (`lineinfile`)
Unlike the `template` or `copy` modules which replace the entire file, `lineinfile` is used to ensure a specific line exists or is modified within a file.
* **Injecting Logic:** Injected the database credentials retrieved from the Vault directly into the application configuration.
* **Positional Control:** Used `insertafter` to ensure the password line is placed logically right after the username, maintaining a readable structure.

### 20. Secure Secrets Management (Ansible Vault)
Hardcoding passwords in playbooks is a major security risk. Ansible Vault provides a way to encrypt variables.
* **Mechanism:** Sensitive variables are stored in an encrypted file (`secret_vars.yml`).
* **Workflow:** * The file is encrypted using `ansible-vault encrypt secret_vars.yml`.
    * During execution, the `--ask-vault-pass` flag is used to provide the decryption key, allowing Ansible to read the values of `mysql_db_user` and `mysql_db_password` into memory securely.


---

## Configuration Details

### Encrypted Variables (`secret_vars.yml`)
*Before encryption (Vault):*
```yaml
mysql_db_user: "rishav_admin"
mysql_db_password: "SuperSecretPassword123"