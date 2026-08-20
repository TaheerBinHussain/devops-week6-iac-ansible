# DevOps Internship - Week 6: Infrastructure as Code & Configuration Management

This repository contains the complete implementation for **Week 6 DevOps Internship** tasks assigned by **Davine Technologies**, covering **Terraform (IaC)**, **Ansible (Configuration Management)**, automated provisioning workflows, execution screenshots, workflow diagrams, and submission documentation.

---

## 📁 Repository Structure

```
devops-week6/
├── terraform/
│   ├── providers.tf         # Docker provider configuration (kreuzwerker/docker)
│   ├── main.tf              # Container & network resource provisioning
│   ├── variables.tf          # Configurable variables (ports, images, tags)
│   └── outputs.tf            # Output metadata (container ID, IP, HTTP endpoint)
├── ansible/
│   ├── inventory.ini        # Target host inventory (docker connection)
│   ├── playbook.yml         # Tasks: packages, appuser, template, nginx service
│   └── templates/
│       └── index.html.j2    # Dynamic Jinja2 application web template
├── docs/
│   ├── DevOps_Week6_IaC_and_Ansible_Report.pdf  # Comprehensive submission PDF
│   ├── report.html          # HTML source of PDF report
│   ├── workflow_diagram.png # Rendered workflow diagram
│   └── workflow_diagram.svg # Vector workflow diagram
├── screenshots/
│   ├── 01_terraform_init.png                    # Terraform initialization
│   ├── 02_terraform_plan.png                    # Resource plan preview
│   ├── 03_terraform_apply.png                   # Infrastructure provisioning
│   ├── 04_ansible_playbook_execution.png        # Playbook execution
│   ├── 05_configured_server_verification.png    # Live HTTP & appuser check
│   ├── 06_ansible_reapply_idempotency.png       # Idempotency & config change
│   └── 07_terraform_destroy.png                 # Resource cleanup
├── scripts/
│   └── render_artifacts.py  # Master execution & artifact renderer
└── README.md                # Project documentation
```

---

## 🚀 Quick Start Guide

### Prerequisites
- Linux OS environment
- Docker (`>= 24.0`)
- Python 3 (`3.10+`)

### 1. Execute Complete Workflow & Build Artifacts
```bash
python3 -m venv venv
source venv/bin/activate
pip install ansible-core reportlab jinja2
python3 scripts/render_artifacts.py
```

### 2. Manual Terraform Execution
```bash
cd terraform
./../bin/terraform init
./../bin/terraform plan
./../bin/terraform apply -auto-approve
```

### 3. Manual Ansible Execution
```bash
cd ansible
./../venv/bin/ansible-playbook -i inventory.ini playbook.yml
```

### 4. Verify Active Application Server
```bash
curl http://localhost:8080
docker exec devops_app_server id appuser
```

---

## 📤 Pushing to GitHub

To submit your assignment to GitHub, run the following commands in this directory:

```bash
git init
git add .
git commit -m "DevOps Internship Week 6 - IaC & Configuration Management Complete Task"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/devops-week6-iac-ansible.git
git push -u origin main
```

---

## 📊 Summary of Accomplishments

1. **Terraform Provisioning**: Successfully containerized application server setup using `kreuzwerker/docker` provider with state tracking (`terraform.tfstate`).
2. **Ansible Automation**: Installed `nginx`, `curl`, `sudo`, created system user `appuser`, rendered custom Jinja2 template, and ensured service persistence.
3. **Idempotency & Change Verification**: Demonstrated smooth configuration updates via re-running Ansible playbooks without server teardown.
4. **Visual Diagrams & Documentation**: Generated `DevOps_Week6_IaC_and_Ansible_Report.pdf`, vector workflow SVG/PNG, and terminal execution screenshots.
