# ☁️ Multi-Environment Infrastructure Design using Terraform Workspaces

<p align="center">

  **🚀 Automated AWS Infrastructure for Dev, Staging & Production**

  *A Terraform-based Infrastructure as Code (IaC) project demonstrating environment isolation, reusable modules, and remote state management.*

</p>

---

## 📌 Project Overview

This project focuses on designing and managing multiple AWS infrastructure environments — **Development, Staging, and Production** — using **Terraform Workspaces** and reusable Terraform modules.

The goal is to create a scalable, organized, and consistent infrastructure setup while maintaining environment-specific configurations and security practices.

## 🎯 Project Objectives

- 🏗️ Build reusable AWS infrastructure using Terraform modules.
- 🌍 Manage multiple environments using Terraform Workspaces.
- ⚙️ Configure environment-specific resources using `.tfvars` files.
- 🔐 Implement security best practices for AWS resources.
- ☁️ Store Terraform state remotely using an Amazon S3 backend.
- 🛡️ Protect important infrastructure resources against accidental destruction.

## 🛠️ Technologies & Tools

| Technology | Purpose |
|---|---|
| Terraform | Infrastructure as Code |
| Amazon Web Services (AWS) | Cloud Infrastructure |
| AWS CLI | AWS Account Management |
| Visual Studio Code | Development Environment |
| Git | Version Control |
| GitHub | Source Code Management |

## ☁️ AWS Resources Created in Configuration

- 🌐 **VPC** – Isolated virtual network for each environment.
- 🔌 **Public Subnet** – Network segment for EC2 instances.
- 🌍 **Internet Gateway** – Internet connectivity.
- 🛣️ **Route Table** – Network traffic routing.
- 🔒 **Security Groups** – Network access control.
- 🖥️ **EC2 Instances** – Compute resources.
- 🪣 **S3 Buckets** – Object storage.

## 🌍 Environment Configuration

Each environment uses separate configurations and resource sizing.

| Environment | EC2 Instance Type | VPC CIDR |
|---|---|---|
| 🧪 Development | `t3.micro` | `10.10.0.0/16` |
| 🧰 Staging | `t3.medium` | `10.20.0.0/16` |
| 🚀 Production | `t3.large` | `10.30.0.0/16` |

## 🔐 Security Implementation

- 🔑 SSH access (Port 22) restricted to a trusted IP address.
- 🌐 HTTP traffic (Port 80) allowed.
- 🔒 HTTPS traffic (Port 443) enabled only in Production.
- 🛡️ S3 Public Access Block enabled.
- 📦 S3 Bucket Versioning enabled.
- 🚫 Terraform `prevent_destroy` lifecycle protection configured.
- ✅ Workspace validation to prevent environment mismatches.
- 🔐 Remote Terraform state encryption enabled.

## 🧩 Terraform Workspaces

Three Terraform workspaces are configured:

- `dev`
- `staging`
- `production`

Workspaces allow each environment to maintain a separate Terraform state.

## 📁 Project Structure

```text
multi-environment-terraform/
│
├── modules/
│   ├── vpc/
│   ├── ec2/
│   ├── security-group/
│   └── s3/
│
├── environments/
│   ├── dev/
│   ├── staging/
│   └── production/
│
├── screenshots/
│
├── backend.tf
├── main.tf
├── outputs.tf
├── providers.tf
├── variables.tf
├── versions.tf
│
├── dev.tfvars
├── staging.tfvars
├── production.tfvars
│
├── .gitignore
└── README.md
```

## ☁️ Remote Backend Configuration

Terraform state is stored in an Amazon S3 remote backend.

**Backend Features:**
- 🪣 Amazon S3 remote state storage.
- 🔐 Server-side encryption enabled through the backend configuration.
- 🔄 S3 Bucket Versioning enabled.
- 🔒 State locking using S3 lockfiles.
- 🚫 Public access blocked on the state bucket.

## ⚙️ Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Check configuration formatting:

```bash
terraform fmt
```

Validate configuration:

```bash
terraform validate
```

List available workspaces:

```bash
terraform workspace list
```

Select Development:

```bash
terraform workspace select dev
terraform plan -var-file="dev.tfvars"
```

Select Staging:

```bash
terraform workspace select staging
terraform plan -var-file="staging.tfvars"
```

Select Production:

```bash
terraform workspace select production
terraform plan -var-file="production.tfvars"
```

## 📸 Project Screenshots

### 1. Project Structure
![Project Structure](screenshots/01-project-structure.png)

### 2. Terraform Workspaces
![Terraform Workspaces](screenshots/02-terraform-workspaces.png)

### 3. Terraform Validation
![Terraform Validation](screenshots/03-terraform-validation.png)

### 4. Dev Environment Plan
![Dev Plan](screenshots/04-dev-environment-plan.png)

### 5. Staging Environment Plan
![Staging Plan](screenshots/05-staging-environment-plan.png)

### 6. Production Environment Plan
![Production Plan](screenshots/06-production-environment-plan.png)

### 7. Security Group Configuration
![Security Group](screenshots/07-security-group-configuration.png)

### 8. S3 Remote Backend
![S3 Backend](screenshots/08-s3-remote-backend.png)

### 9. EC2 Module Configuration
![EC2 Module](screenshots/09-ec2-module-configuration.png)

### 10. VPC Module Configuration
![VPC Module](screenshots/10-vpc-module-configuration.png)

### 11. Dev Variables
![Dev Variables](screenshots/11-dev-variables.png)

### 12. Staging Variables
![Staging Variables](screenshots/12-staging-variables.png)

### 13. Production Variables
![Production Variables](screenshots/13-production-variables.png)
## ✅ Project Status

- [x] Terraform project structure created.
- [x] Reusable Terraform modules configured.
- [x] Dev, Staging, and Production configurations prepared.
- [x] Terraform workspaces configured.
- [x] S3 remote backend configured.
- [x] Terraform formatting and validation completed.
- [x] Environment-specific Terraform plans reviewed.
- [ ] AWS infrastructure deployment using `terraform apply` — not yet performed.

## 🎓 Learning Outcomes

Through this project, I explored:

- Infrastructure as Code (IaC).
- AWS infrastructure provisioning concepts.
- Terraform modules and workspaces.
- Remote state management.
- Environment-specific infrastructure design.
- Cloud security and resource protection.
- Git and GitHub version control.

## 👩‍💻 Author
**Rudrani Gawande**

**Terraform Infrastructure Design Project**

*Built as part of an Internship Project.*

---

⭐ **If you find this project useful, feel free to explore the repository!**
