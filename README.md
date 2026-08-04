# Azure AKS Terraform  CI/CD Pipeline

[![CI](https://github.com/Vaibhavsingh590/azure-aks-terraform-cicd-pipeline/actions/workflows/terraform-ci.yml/badge.svg)](https://github.com/Vaibhavsingh590/azure-aks-terraform-cicd-pipeline/actions/workflows/terraform-ci.yml)

Azure • AKS • Terraform • GitHub Actions • DevOps • SRE

## Overview

This project demonstrates an end-to-end Infrastructure as Code (IaC) and CI/CD workflow for provisioning and validating Microsoft Azure infrastructure using Terraform and GitHub Actions.

The repository follows DevOps best practices by integrating automated code formatting, validation, static analysis, security scanning, documentation generation, and a deployment simulation pipeline.

The implementation is designed to reflect enterprise DevOps workflows commonly used for Azure Kubernetes Service (AKS) environments.

---

## Architecture

![Architecture](images/architecture.png)

---

## Project Structure

```
.
├── .github
│   └── workflows
│       ├── terraform-ci.yml
│       └── deploy.yml
│
├── dev
│   ├── backend.tf
│   ├── backend.tf.example
│   ├── provider.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   ├── main.tf
│   ├── outputs.tf
│   ├── external-secrets.tf
│   ├── kubernetes-resources.tf
│   ├── manifests
│   └── scripts
│
├── prod
├── test
├── images
│   └── architecture.png
│
├── manifest-files
├── .gitignore
└── README.md
```

---

## Technologies

- Microsoft Azure
- Terraform
- GitHub Actions
- Azure Kubernetes Service (AKS)
- GitHub
- TFLint
- Checkov
- Terraform Docs
- YAML
- Bash

---

## CI Pipeline

The Continuous Integration workflow automatically executes whenever code is pushed or a Pull Request is created.

The pipeline performs the following validations:

- Terraform Format Check
- Terraform Initialization
- Terraform Validate
- TFLint Static Analysis
- Checkov Security Scan
- Terraform Documentation Generation

This ensures infrastructure code remains consistent, secure, and production ready before deployment.

---

## CD Pipeline

The Continuous Delivery workflow is manually triggered using GitHub Actions.

The workflow performs:

- Terraform Plan (Simulation)
- Deployment Approval Stage
- Artifact Generation
- Deployment Simulation

The deployment is intentionally simulated so the project can be executed without requiring an active Azure subscription while still demonstrating an enterprise CI/CD workflow.

---

## Workflow

```
Developer

      │

      ▼

GitHub Repository

      │

      ▼

GitHub Actions CI

      │

      ├── Terraform fmt

      ├── Terraform validate

      ├── TFLint

      ├── Checkov

      └── Terraform Docs

      │

      ▼

GitHub Actions CD

      │

      ├── Terraform Plan

      ├── Manual Approval

      ├── Deployment Simulation

      └── Artifact Upload
```

---

## Features

- Infrastructure as Code using Terraform
- GitHub Actions based CI/CD
- Static code validation
- Security scanning using Checkov
- Terraform linting
- Documentation automation
- Manual deployment approval
- Deployment simulation
- Artifact upload
- Multi-environment folder structure
- Production-style repository layout

---

## Repository Highlights

- Modular Terraform configuration
- Environment separation (dev, test, prod)
- GitHub Actions automation
- Infrastructure validation before deployment
- Security-first pipeline
- Documentation generation
- Resume-ready DevOps project structure

---

## Future Enhancements

- Azure Remote State using Storage Account
- Azure Key Vault integration
- Azure Managed Identity
- AKS deployment automation
- Helm deployment
- ArgoCD GitOps integration
- Azure Monitor integration
- Production deployment pipeline

---

## Learning Objectives

This project demonstrates practical implementation of:

- Infrastructure as Code
- Continuous Integration
- Continuous Delivery
- Terraform
- Azure DevOps concepts
- GitHub Actions
- Infrastructure validation
- Security scanning
- DevOps automation

---

## Author

Vaibhav Singh

Site Reliability & DevOps Engineer

GitHub:
https://github.com/Vaibhavsingh590

LinkedIn:
https://linkedin.com/in/vaibhav-singh-043047158
