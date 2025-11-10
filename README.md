# Secure Web App with Public Proxy + Private Backend on AWS (Terraform)

This Terraform project builds a secure, production-like architecture on AWS consisting of public reverse proxies and private backend web servers, all managed through modular Terraform code.

---

## 🌐 Architecture Overview

- **VPC** with:
  - 2 Public Subnets (Nginx Reverse Proxies)
  - 2 Private Subnets (Flask Backend App Servers)
- **Internet Gateway + NAT Gateway**
- **2 Application Load Balancers (ALB)**:
  - **Public ALB:** Receives internet traffic → routes to proxies
  - **Internal ALB:** Receives proxy traffic → routes to backend EC2s
- **Provisioners:**
  - `remote-exec` to configure Nginx and Flask
  - `file` to copy backend application files
  - `local-exec` to write IPs to `all-ips.txt`
- **Remote State Management:** S3 bucket with DynamoDB locking
- **Workspace:** `dev`

---

## 🧩 Modules

| Module | Description |
|---------|--------------|
| `vpc` | Creates the main VPC |
| `subnets` | Creates 2 public and 2 private subnets |
| `nat_igw` | Internet Gateway, NAT Gateway, and routing |
| `security_groups` | Security groups for ALBs, proxies, and backends |
| `alb` | Public and internal ALBs with target groups |
| `ec2` | EC2 instances for proxies and backends with provisioners |

---

## ⚙️ Requirements

- Terraform ≥ **1.6**
- AWS CLI configured with IAM credentials
- SSH key pair available locally (`~/.ssh/id_rsa` and `.pub`)

---

## 🪜 Deployment Steps

1. **Clone the repository**
   ```bash
   git clone https://github.com/<your-username>/terraform-secure-webapp.git
   cd terraform-secure-webapp

