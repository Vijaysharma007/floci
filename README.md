# Local AWS Infrastructure & Microservice Automation with Floci & Terraform

![Terraform](https://img.shields.io/badge/Terraform-1.5+-623CE4?style=for-the-badge&logo=terraform&logoColor=white)
![AWS](https://img.shields.io/badge/AWS-Local%20Floci-232F3E?style=for-the-badge&logo=amazon-aws&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.11+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Flask](https://img.shields.io/badge/Flask-Web%20Framework-000000?style=for-the-badge&logo=flask&logoColor=white)

An enterprise-ready, modular Infrastructure as Code (IaC) repository designed to provision cloud infrastructure locally using **Terraform** and **Floci**. This project automates the deployment of a high-availability network architecture alongside a self-bootstrapping Flask microservice.

---

## 🏗 Architecture Overview

```
                         +-----------------------------------+
                         |       Local Host Machine          |
                         |     (Browser: localhost:30000)    |
                         +-----------------+-----------------+
                                           |
                                           | Port Forwarding
                                           v
+-----------------------------------------------------------------------------------+
| Floci AWS Local Environment                                                       |
|                                                                                   |
|   +---------------------------------------------------------------------------+   |
|   | AWS VPC (10.0.0.0/16)                                                     |   |
|   |                                                                           |   |
|   |   +-------------------------------------------------------------------+   |   |
|   |   | Public Subnet (10.0.1.0/24)                                       |   |   |
|   |   |                                                                   |   |   |
|   |   |   +-----------------------------------------------------------+   |   |   |
|   |   |   | Security Group (Port 80 Ingress)                          |   |   |   |
|   |   |   |                                                           |   |   |   |
|   |   |   |   +---------------------------------------------------+   |   |   |   |
|   |   |   |   | EC2 Instance (Amazon Linux 2023 Container)        |   |   |   |   |
|   |   |   |   |                                                   |   |   |   |   |
|   |   |   |   |   - Automated UserData Bootstrap                  |   |   |   |   |
|   |   |   |   |   - Python 3 & Dependencies Installed             |   |   |   |   |
|   |   |   |   |   - Production Gunicorn WSGI Server               |   |   |   |   |
|   |   |   |   |   - Flask Service running on Port 80              |   |   |   |   |
|   |   |   |   +---------------------------------------------------+   |   |   |   |
|   |   |   +-----------------------------------------------------------+   |   |   |
|   |   +-------------------------------------------------------------------+   |   |
|   +---------------------------------------------------------------------------+   |
+-----------------------------------------------------------------------------------+
```

---

## 📁 Repository Structure

```text
floci/
├── modules/
│   ├── vpc/                  # Network Infrastructure Module
│   │   ├── main.tf           # VPC, Subnet, Internet Gateway, Route Tables
│   │   ├── variables.tf      # Subnet & CIDR Inputs
│   │   └── outputs.tf        # Exported VPC and Subnet IDs
│   │
│   └── ec2/                  # Compute Infrastructure Module
│       ├── main.tf           # EC2 Instance & UserData Bootstrap Script
│       ├── variables.tf      # AMI, Subnet, and SG Inputs
│       └── outputs.tf        # Exported Instance IDs
│
├── main.tf                   # Root Terraform Module & Local Endpoint Providers
├── variables.tf              # Root Variable Definitions
├── terraform.tfvars          # Production Variable Assignments
├── .gitignore                # State, Binary, and IDE Exclusion Rules
└── README.md                 # Project Documentation
```

---

## 🚀 Getting Started

### Prerequisites

* [Terraform](https://www.terraform.io/downloads) (>= 1.0.0)
* [Docker Desktop](https://www.docker.com/products/docker-desktop/)
* [Git](https://git-scm.com/)
* [Floci Engine](https://hub.docker.com/r/floci/floci) running locally on port `4566`

---

## 🔧 Step-by-Step Deployment

### 1. Clone the Repository
```bash
git clone https://github.com/Vijaysharma007/floci.git
cd floci
```

### 2. Initialize Terraform
Initialize the root module and download provider plugins:
```bash
terraform init
```

### 3. Review Provisioning Plan
Inspect the resources Terraform will build in your local environment:
```bash
terraform plan
```

### 4. Deploy Infrastructure
Apply the deployment to provision network components and launch the EC2 service:
```bash
terraform apply -auto-approve
```

---

## 🧪 Verification & Testing

Once `terraform apply` finishes, the EC2 instance automatically installs all system utilities and launches the Python web app via `user_data`.

1. **Check Local Container Status:**
   ```powershell
   docker ps
   ```
   Look for the `floci-ec2-fwd-...` container mapping port `30000` to port `80`.

2. **Access the Application:**
   Open Google Chrome and navigate to:
   ```text
   http://localhost:30000
   ```

3. **Expected JSON API Output:**
   ```json
   {
     "environment": "production-local",
     "message": "Deployment Successful via Automated Terraform Pipeline!",
     "status": "healthy"
   }
   ```

---

## 🧹 Cleanup

To destroy all local AWS infrastructure and containers created by Terraform:
```bash
terraform destroy -auto-approve
```

---

## 👤 Author

**Vijay Sharma**
* **GitHub:** [@Vijaysharma007](https://github.com/Vijaysharma007)
* **Role:** Cloud & Infrastructure Engineer
