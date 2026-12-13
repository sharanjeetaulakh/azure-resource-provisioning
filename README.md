# ☁️ Azure Infrastructure as Code (IaC)

### Build · Automate · Manage · Scale

**A centralized Terraform repository for provisioning and managing Microsoft Azure infrastructure through reusable, modular, and parameterized Infrastructure as Code.**

This repository provides reusable Terraform configurations for deploying, managing, and automating Azure cloud resources.

The objective is to maintain a centralized infrastructure codebase that can be reused across multiple Azure projects, Resource Groups, and environments.

From Virtual Machines and Networking to PostgreSQL Flexible Server, App Service Plans, Web Apps, API Services, Storage, Security, and Containers — this repository aims to simplify Azure infrastructure provisioning through Terraform.

---

## 🎯 Project Objectives

- Centralize Azure infrastructure provisioning in one repository.
- Develop reusable and modular Terraform configurations.
- Automate Azure resource deployment and management.
- Support multiple Resource Groups and environments.
- Maintain consistent naming conventions and configurations.
- Reduce repetitive Terraform code.
- Implement secure infrastructure and remote state management.
- Build scalable and maintainable infrastructure.

---

## ☁️ Azure Services Coverage

### 1. Resource Management
- Resource Groups
- Subscription-level configurations
- Management Groups
- Resource Locks
- Resource Tags

### 2. Networking & Connectivity
- Virtual Networks (VNet)
- Subnets
- Network Security Groups (NSG)
- Public IP Addresses
- Network Interfaces
- Azure Load Balancer
- Application Gateway
- Azure Firewall
- Private Endpoints
- Private DNS Zones
- NAT Gateway
- VNet Peering
- VPN Gateway

### 3. Compute & Virtual Machines
- Linux Virtual Machines
- Windows Virtual Machines
- Managed Disks
- Virtual Machine Scale Sets
- Availability Sets
- Azure Bastion
- Custom Script Extensions

### 4. App Services & Application Hosting
- App Service Plans (Linux / Windows)
- Linux Web Apps
- Windows Web Apps
- Backend API Web Apps
- Frontend Web Apps
- Deployment Slots
- Application Settings
- Connection Strings
- Managed Identity
- Autoscale Settings
- Application Insights

### 5. API & Integration Services
- Azure API Management
- API Hosting
- Azure Functions
- Logic Apps
- Service Bus
- Event Grid
- Event Hubs

### 6. Database Services
- Azure Database for PostgreSQL Flexible Server
- Azure Database for MySQL Flexible Server
- Azure SQL Server
- Azure SQL Database
- Azure Cosmos DB
- Azure Managed Redis

### 7. Storage Services
- Storage Accounts
- Blob Containers
- Azure File Shares
- Queue Storage
- Table Storage
- Lifecycle Management
- Storage Private Endpoints

### 8. Security & Identity
- Azure Key Vault
- Managed Identities
- Azure RBAC
- Role Assignments
- Custom Role Definitions
- Key Vault Access Management
- Disk Encryption

### 9. Containers & Kubernetes
- Azure Container Registry (ACR)
- Azure Container Instances (ACI)
- Azure Container Apps
- Azure Kubernetes Service (AKS)
- AKS Node Pools
- Container App Environments

### 10. Monitoring & Observability
- Log Analytics Workspace
- Application Insights
- Diagnostic Settings
- Azure Monitor Alerts
- Action Groups
- Metric Alerts

*Additional Azure services and Terraform modules will be introduced as the repository evolves.*

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Microsoft Azure | Cloud Platform |
| Terraform | Infrastructure as Code |
| AzureRM Provider | Azure Resource Management |
| Azure CLI | Authentication & Management |
| Git | Version Control |
| GitHub | Source Code Management |
| Azure DevOps | CI/CD Automation |
| Linux | Cloud Administration |
| YAML | Pipeline Configuration |

---

## ⚙️ Prerequisites

Before deploying infrastructure, ensure the following are available:

- Active Azure Subscription
- Terraform CLI
- Azure CLI
- Git
- Appropriate Azure RBAC permissions

### Verify Installations

```bash
terraform version
az version
git --version
```

### Authenticate with Azure

```bash
az login
```

Select the required subscription:

```bash
az account set --subscription "<SUBSCRIPTION_ID>"
```

Verify the active subscription:

```bash
az account show
```

---

## 🚀 Getting Started

### Step 1: Clone Repository

```bash
git clone https://github.com/sharanjeetaulakh/azure-infrastructure-as-code.git

cd azure-infrastructure-as-code
```

### Step 2: Configure Terraform

Create Terraform configuration files for the Azure service you want to deploy.

Define the required variables, such as:

- Resource Group Name
- Azure Region
- Resource Name
- SKU / Pricing Tier
- Networking Configuration
- Environment
- Tags
- Service-specific settings

### Step 3: Initialize Terraform

```bash
terraform init
```

### Step 4: Format and Validate

```bash
terraform fmt -recursive
terraform validate
```

### Step 5: Review Deployment Plan

```bash
terraform plan
```

### Step 6: Deploy Azure Infrastructure

```bash
terraform apply
```

### Step 7: Destroy Resources When Required

```bash
terraform destroy
```

**Important:** Always verify the target subscription, Resource Group, and environment before applying or destroying infrastructure.

---

## 🧩 Terraform Module Approach

The repository follows a modular and reusable Infrastructure as Code approach.

Each Azure service can be configured using parameterized Terraform resources and reusable modules.

For example, an application infrastructure deployment may include:

- Resource Group
- Virtual Network and Subnets
- Network Security Groups
- App Service Plan
- Backend Web App
- Frontend Web App
- PostgreSQL Flexible Server
- Key Vault
- Managed Identity
- Application Insights

Modules can be independently maintained and combined to provision complete application environments.

---

## 🌍 Environment Management

Infrastructure deployments can support multiple environments.

| Environment | Purpose |
|---|---|
| Development | Development and experimentation |
| Testing | Validation and integration testing |
| Production | Production workloads |

Environment-specific configurations can control:

- Resource naming conventions
- Azure regions
- VM sizes
- App Service SKUs
- PostgreSQL compute and storage
- Network address spaces
- Application settings
- Monitoring configurations

---

## 🔐 Security & Best Practices

Security and maintainability are important aspects of this repository.

- Use Azure Storage remote backend for Terraform state.
- Enable state locking where supported by the backend.
- Never commit Terraform state files.
- Never commit passwords, tokens, or client secrets.
- Use Azure Key Vault for secret management.
- Prefer Managed Identity authentication.
- Apply least-privilege access using Azure RBAC.
- Use Private Endpoints where required.
- Follow consistent Azure naming conventions.
- Parameterize resource configurations.
- Review Terraform plans before deployment.
- Separate development, testing, and production configurations.
- Pin Terraform and provider versions.

---

## 🔄 Infrastructure Automation & CI/CD

The repository can be integrated with Azure DevOps or GitHub Actions to automate infrastructure workflows.

### Typical Terraform CI/CD Workflow

```text
Developer
    |
    v
Git Commit & Push
    |
    v
GitHub Repository
    |
    v
CI/CD Pipeline
    |
    v
Terraform Init
    |
    v
Terraform Format & Validate
    |
    v
Terraform Plan
    |
    v
Approval (Production)
    |
    v
Terraform Apply
    |
    v
Azure Infrastructure
```

Automation capabilities can include:

- Terraform formatting and validation.
- Infrastructure deployment planning.
- Automated deployment workflows.
- Environment-based deployments.
- Production approval workflows.
- Infrastructure change management.

---

## 📈 Future Enhancements

- Additional Azure service modules.
- Advanced Terraform module composition.
- Automated CI/CD pipelines.
- Policy-as-Code integration.
- Infrastructure testing and validation.
- Azure Monitor integration.
- Multi-environment deployment automation.
- Advanced networking and hybrid connectivity.
- Infrastructure cost optimization.
- Architecture documentation.

---

## 📚 Learning & Implementation

This repository also serves as a practical implementation reference for:

- Azure Cloud Infrastructure
- Terraform Modules and Reusability
- Infrastructure as Code
- Azure Networking and Security
- IaaS and PaaS Deployments
- Cloud Architecture
- DevOps Automation
- CI/CD Integration

Each implemented service will include its Terraform configurations, input variables, outputs, and deployment documentation.

---

## 👩‍💻 Author

**Sharanjeet Kaur**

DevOps Engineer | Azure | Terraform | Azure DevOps | CI/CD | Docker | Linux

GitHub: [@sharanjeetaulakh](https://github.com/sharanjeetaulakh)

---

## ⭐ Repository Goals

One centralized repository to build, provision, automate, and manage Azure infrastructure using Terraform.

**One Repository · Multiple Resource Groups · Multiple Azure Services · Reusable Infrastructure**

*Building reliable, scalable, and secure cloud infrastructure through automation and Infrastructure as Code.*

---

⭐ If you find this project useful, consider giving it a star!