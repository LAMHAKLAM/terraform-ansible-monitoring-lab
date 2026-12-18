# Terraform + Ansible + Monitoring Lab

Automated AWS provisioning and monitoring setup with GitHub Actions CI validation.

## Architecture Flow
1. **Terraform** provisions AWS infrastructure (EC2, Security Groups, Key Pair) using parameterized variables and an **S3 remote state backend** with native locking (`use_lockfile = true`).
2. **Inventory Handoff:** Terraform's `local_file` resource generates the Ansible inventory dynamically from the provisioned EC2 IP.
3. **Ansible & Monitoring:** Provisions the target host with `node_exporter` and integrates it into **Prometheus** and **Grafana** dashboards.
4. **GitHub Actions CI:** Automatically runs `terraform fmt -check`, `terraform init -backend=false`, and `terraform validate` on every push and pull request to `main`.

## Repository Structure
- `main.tf` — EC2 instance, Security Groups (SSH, HTTP, node_exporter `:9100`, ICMP), and key pair
- `variables.tf` — Parameterized input variables
- `backend.tf` — S3 remote state backend with native state locking
- `inventory.tf` — Dynamic Ansible inventory generation via `local_file`
- `.github/workflows/terraform.yml` — Automated CI formatting and validation pipeline
- `.gitignore` — Excludes `.terraform/`, state files (`*.tfstate*`), `.tfvars`, and keys
