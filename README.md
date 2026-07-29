# azure-devops-terraform-aks
End to end devops project using Azure devops,Terraform, and AKS with CI/CD implemetation.
# Azure DevOps End-to-End Infrastructure Automation on Microsoft Azure

## 📌 Overview

This project demonstrates an end-to-end infrastructure deployment on Microsoft Azure using Infrastructure as Code (Terraform) and Kubernetes best practices.

The infrastructure provisions Azure resources, deploys an Azure Kubernetes Service (AKS) cluster, securely manages secrets using Azure Key Vault and External Secrets Operator, and implements GitOps-based application deployment using ArgoCD.

The project is organized into separate environments (Development, Test, and Production) to simulate an enterprise-grade deployment strategy.

---

## 🚀 Key Features

- Infrastructure as Code (IaC) using Terraform
- Multi-environment deployment (Dev, Test, Prod)
- Remote Terraform state using Azure Storage Account
- Azure Kubernetes Service (AKS)
- Azure Key Vault integration
- External Secrets Operator
- GitOps deployment using ArgoCD
- Helm-based Kubernetes package management
- Modular Terraform configuration
- Bash automation scripts for post-deployment tasks

---

## 🏗 Architecture

## 🏗 Architecture

![Azure DevOps GitOps Architecture](images/architecture.png)

```
                        GitHub Repository
                               │
                               ▼
                         Terraform Apply
                               │
                               ▼
                     Microsoft Azure Resources
                 ┌─────────────────────────────────┐
                 │ Resource Group                  │
                 │ Storage Account (Backend)       │
                 │ Virtual Network                 │
                 │ Azure Kubernetes Service (AKS)  │
                 │ Azure Key Vault                 │
                 └─────────────────────────────────┘
                               │
                               ▼
                         Kubernetes Cluster
                 ┌─────────────────────────────────┐
                 │ External Secrets Operator       │
                 │ ArgoCD                          │
                 │ Sample Application              │
                 └─────────────────────────────────┘
```

---

## 🛠 Technologies Used

| Category | Technologies |
|----------|--------------|
| Cloud | Microsoft Azure |
| Infrastructure as Code | Terraform |
| Container Orchestration | Azure Kubernetes Service (AKS) |
| Secret Management | Azure Key Vault |
| GitOps | ArgoCD |
| Package Management | Helm |
| Scripting | Bash |
| Version Control | Git & GitHub |
| CLI Tools | Azure CLI, kubectl |

---

## 📂 Repository Structure

```
.
├── dev/
│   ├── manifests/
│   ├── scripts/
│   ├── backend.tf
│   ├── external-secrets.tf
│   ├── kubernetes-resources.tf
│   ├── main.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── terraform.tfvars
│   └── variables.tf
│
├── test/
│
├── prod/
│
├── manifest-files/
│
├── .gitignore
├── README.md
└── LICENSE
```

---

## 📁 Folder Description

| Folder | Purpose |
|---------|----------|
| dev | Development environment Terraform configuration |
| test | Test environment configuration |
| prod | Production environment configuration |
| manifests | Kubernetes resource manifests |
| scripts | Bash automation scripts |
| manifest-files | Shared Kubernetes manifests |

---

## ⚙ Prerequisites

Before deploying the project, ensure the following tools are installed:

- Terraform
- Azure CLI
- kubectl
- Helm
- Git
- Visual Studio Code

An active Microsoft Azure subscription is also required.

---

## 🚀 Deployment Steps

### Clone Repository

```bash
git clone <repository-url>
cd <repository-name>
```

---

### Login to Azure

```bash
az login
```

---

### Initialize Terraform

```bash
terraform init
```

---

### Validate Configuration

```bash
terraform validate
```

---

### Generate Execution Plan

```bash
terraform plan
```

---

### Deploy Infrastructure

```bash
terraform apply
```

---

### Configure AKS Credentials

```bash
az aks get-credentials \
  --resource-group <resource-group> \
  --name <aks-cluster>
```

---

### Install External Secrets Operator

```bash
./scripts/install-external-secrets.sh
```

---

### Deploy Application using ArgoCD

```bash
./scripts/deploy-argocd-app.sh
```

---

## 🔐 Security

This project follows security best practices:

- Secrets are stored in Azure Key Vault
- Secrets are synchronized to Kubernetes using External Secrets Operator
- Terraform state is stored remotely
- Sensitive files are excluded using `.gitignore`
- No credentials are stored in the repository

---

## 🌱 Environments

The project supports separate infrastructure configurations for:

- Development
- Test
- Production

Each environment can be deployed independently.

---

## 📋 Terraform Components

The project provisions Azure resources including:

- Resource Group
- Storage Account (Terraform Backend)
- Virtual Network
- Azure Kubernetes Service (AKS)
- Azure Key Vault
- Managed Identity
- Kubernetes Resources

---

## 📚 Learning Outcomes

This project helped strengthen practical knowledge in:

- Terraform Infrastructure as Code
- Azure Resource Provisioning
- Azure Kubernetes Service
- GitOps using ArgoCD
- Azure Key Vault Integration
- Kubernetes Secret Management
- Helm Deployments
- Enterprise Infrastructure Organization

---

## 🔮 Future Enhancements

Planned improvements include:

- Azure DevOps CI/CD Pipeline
- GitHub Actions
- Azure Monitor Integration
- Prometheus & Grafana Monitoring
- Log Analytics Workspace
- Policy as Code
- Automated Security Scanning
- Disaster Recovery Enhancements

---

## 📄 License

This project is intended for learning, experimentation, and portfolio purposes.