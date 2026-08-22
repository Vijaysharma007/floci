#Local AWS Infrastructure & Microservice Automation with Floci & Terraform

An enterprise-ready, modular Infrastructure as Code (IaC) repository designed to provision cloud infrastructure locally using Terraform and Floci.
This project automates the deployment of a high-availability network architecture alongside a self-bootstrapping Flask microservice.

Architecture Overview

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

Repository Structure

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

Getting Started
Prerequisites

* [Floci Engine](https://hub.docker.com/r/floci/floci) running locally on port `4566`
* [Docker Desktop](https://www.docker.com/products/docker-desktop/)
* [Terraform](https://www.terraform.io/downloads) (>= 1.0.0)

---

Step-by-Step Deployment

1. Clone the Repository

git clone https://github.com/Vijaysharma007/floci.git
cd floci

2. Initialize Terraform
Initialize the root module and download provider plugins:

terraform init

3. Review Provisioning Plan
Inspect the resources Terraform will build in your local environment:

terraform plan

4. Deploy Infrastructure
Apply the deployment to provision network components and launch the EC2 service:

terraform apply -auto-approve


Verification & Testing

Once `terraform apply` finishes, the EC2 instance automatically installs all system utilities and launches the Python web app via `user_data`.

1. Check Local Container Status:

   docker ps
   Look for the `floci-ec2-fwd-...` container mapping port `30000` to port `80`.

2. Access the Application:
   Open Google Chrome and navigate to:
 
   http://localhost:30000


3. Expected JSON API Output:
   {
     "environment": "production-local",
     "message": "Deployment Successful via Automated Terraform Pipeline!",
     "status": "healthy"
   }
   ```

---

Cleanup

To destroy all local AWS infrastructure and containers created by Terraform:

terraform destroy -auto-approve

## 👤 Author

**Vijay Sharma**
* **GitHub:** [@Vijaysharma007](https://github.com/Vijaysharma007)
* **Role:** Cloud & Infrastructure Engineer
