# 🚀 Finish Line 2026 – Infrastructure Provisioning (Terraform + AWS EKS)

##  Project Overview

This project implements a **modular, production-grade Infrastructure as Code (IaC) solution** using Terraform to provision a secure and scalable AWS environment.

The architecture is designed to deploy:

* A **highly available VPC** across 3 Availability Zones
* A **private Amazon EKS cluster** with managed node groups
* A **secure Jumphost (bastion)** for administrative access
* A **shared Application Load Balancer (ALB)** for ingress
* A **remote Terraform backend (S3 + DynamoDB)** for state management

This implementation follows **DevSecOps principles**, emphasizing:

* Least privilege access
* Infrastructure modularity
* Security-first networking
* Verification-driven deployment

---

##  Architecture Overview

### Core Components

| Layer          | Description                                                          |
| -------------- | -------------------------------------------------------------------- |
| **Networking** | VPC with 3 public + 3 private subnets across 3 AZs, IGW, NAT Gateway |
| **Compute**    | Amazon EKS cluster with Bottlerocket-based worker nodes              |
| **Access**     | Jumphost (Amazon Linux 2023) with restricted SSH access              |
| **Ingress**    | Shared ALB with IngressGroup tagging                                 |
| **IAM**        | Role-based access with least privilege                               |
| **State Mgmt** | S3 backend with DynamoDB locking                                     |

---

## 📁 Project Structure

```
Terraform-infra-Project/
│
├── bootstrap/                  # Backend provisioning (S3 + DynamoDB)
│   ├── s3.tf
│   ├── dynamodb.tf
│   └── main.tf
│
├── modules/
│   ├── vpc/                   # VPC, subnets, NAT, routing
│   ├── eks/                   # EKS cluster + node groups
│   ├── iam/                   # IAM roles and policies
│   ├── jumphost/              # EC2 bastion + user-data
│   ├── alb/                   # Application Load Balancer
│   └── keypair/               # SSH key management
│
├── environment/
│   └── dev/
│       ├── main.tf            # Root module
│       ├── variables.tf
│       └── terraform.tfvars
│
└── scripts/
    └── jumphost_userdata.sh   # Bootstrap script
```

---

## ⚙️ Prerequisites

Ensure you have:

* Terraform ≥ 1.5
* AWS CLI v2 configured
* AWS account with appropriate permissions
* Git

---

##  Deployment Workflow

### 1️⃣ Bootstrap Backend (S3 + DynamoDB)

```bash
cd bootstrap
terraform init
terraform apply
```

This provisions:

* S3 bucket for Terraform state
* DynamoDB table for state locking

---

### 2️⃣ Deploy Infrastructure

```bash
cd environment/dev
terraform init
terraform plan
terraform apply
```

---

## 🔐 Security Design

### Key Security Features

* **Private EKS Endpoint** (no public API exposure)
* **Jumphost restricted via IP CIDR**
* **IAM Least Privilege Policies**
* **SSM-enabled instances (no SSH required for nodes)**
* **Encrypted Terraform state (S3 SSE)**
* **Public access blocking on S3**

---

## 🖥️ Jumphost Capabilities

The jumphost is automatically provisioned with:

* `kubectl`
* AWS CLI v2
* `helm`
* `kustomize`
* MySQL client

It also automatically configures:

```bash
aws eks update-kubeconfig
```

---

## 🔍 Validation & Verification

### ✅ 1. Verify EKS Nodes

```bash
kubectl get nodes
```

Expected:

* Exactly **2 nodes**
* Status: `Ready`

---

### ✅ 2. Verify Tooling

```bash
aws --version
kubectl version --client
helm version
kustomize version
```

---

### ✅ 3. Verify Cluster Access

```bash
aws eks describe-cluster --name <cluster-name> --region us-east-1
```

---

## 🔧 Troubleshooting Guide

| Issue                        | Root Cause                   | Resolution                           |
| ---------------------------- | ---------------------------- | ------------------------------------ |
| `kubectl: command not found` | Tool not installed           | Re-run user-data or install manually |
| `i/o timeout`                | Private endpoint unreachable | Check SG rules + VPC routing         |
| `Unauthorized`               | Missing IAM/RBAC mapping     | Verify EKS access entry              |
| `AccessDeniedException`      | IAM policy missing           | Add `eks:DescribeCluster`            |

---

## 🧪 DevSecOps Best Practices Applied

* Modular Terraform design
* Remote state with locking
* Immutable infrastructure
* Idempotent provisioning
* Security group isolation
* Explicit dependency management (`depends_on`)
* Parameterized environments

---

## 📊 Key Design Decisions

### 1. Private EKS Cluster

Enhances security by restricting control plane access to internal VPC traffic only.

### 2. Jumphost Pattern

Provides a controlled entry point for cluster administration.

### 3. Bottlerocket AMI

* Minimal attack surface
* Optimized for container workloads

### 4. Shared ALB (IngressGroup)

Supports multi-service ingress using a single load balancer.

---

## 📚 Real-World Use Cases

This architecture can be applied in:
* Enterprise Kubernetes platforms
* Multi-team microservices environments
* Dev/Test sandbox environments

---

## 🧠 Learning Outcomes

This project demonstrates:

* Advanced Terraform modularization
* Secure AWS networking design
* Kubernetes infrastructure provisioning
* IAM and RBAC integration
* Production-grade DevOps practice

---

## 📜 License

This project is for educational and demonstration purposes.

---

## ✅ Final Notes

This implementation adheres to:

* **Security-first architecture**
* **Verification-driven deployment**
* **Industry-grade DevSecOps standards**

---

 *“Infrastructure should be reproducible, secure, and self-validating — not manually configured.”*
