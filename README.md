
# Provisioning the Amazon EKS cluster using Terraform

Over the past few weeks, I worked on building an end-to-end GitOps deployment pipeline on AWS, combining Infrastructure as Code, Kubernetes, CI/CD automation, and GitOps practices. This repository contains the Terraform code to provision the **Amazon EKS** cluster infrastructure. The project demonstrates how to implement **GitOps with ArgoCD** step by step — dockerizing the application, provisioning the infrastructure using **Terraform**, and automating deployments through a **Kubernetes manifest repository** that ArgoCD watches and syncs continuously.

## Architecture Diagram

<!-- Replace the URL below with your own image URL or upload the image to the repo and reference it -->
![Architecture Diagram](https://raw.githubusercontent.com/abhijeet-007/gitops-project-terraform/main/Gitops_proj_flow.png)


## Installation

Follow the below steps to provision the infrastructure.

1️⃣ Clone the repo

```
git clone https://github.com/abhijeet-007/gitops-project-terraform.git
```

2️⃣ Install dependencies

```
cd ToDo-App/
terraform init
```

3️⃣ Configure the S3 backend — edit `ToDo-App/backend.tf`

```hcl
terraform {
  backend "s3" {
    bucket         = "S3-BUCKET-NAME"
    key            = "backend/TFSTATE-FILE.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "DYNAMODB-TABLE-NAME"
  }
}
```

4️⃣ Set up variables — create `ToDo-App/terraform.tfvars`

```hcl
REGION        = "ap-south-1"
PROJECT_NAME  = "ToDo-App"
VPC_CIDR      = "10.0.0.0/16"
PUB_SUB1_CIDR = "10.0.1.0/24"
PUB_SUB2_CIDR = "10.0.2.0/24"
PRI_SUB3_CIDR = "10.0.3.0/24"
PRI_SUB4_CIDR = "10.0.4.0/24"
```

5️⃣ Preview the infrastructure changes

```
terraform plan
```

6️⃣ Provision the infrastructure

```
terraform apply
```

Type `yes` when prompted, or use `--auto-approve` to skip confirmation.

7️⃣ Update kubeconfig to connect to the EKS cluster

```
aws eks update-kubeconfig --region ap-south-1 --name ToDo-App
```

8️⃣ Verify nodes are ready

```
kubectl get nodes
```


## This project contains Three GitHub repositories

➡️ [Application Source Code](https://github.com/abhijeet-007/GitOps_project)

➡️ [Terraform Infrastructure Code](https://github.com/abhijeet-007/gitops-project-terraform)

➡️ [Kubernetes Manifest Repository](https://github.com/abhijeet-007/GitOps-project-kube-manifest)
