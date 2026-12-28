# Terraform AWS IAM

A Terraform-based project for managing **AWS Identity and Access Management (IAM)** infrastructure using Infrastructure as Code (IaC).

This repository provides a structured starting point for defining and managing AWS IAM configurations through Terraform.

## Overview

AWS IAM (Identity and Access Management) helps securely manage access to AWS resources. It allows administrators to control who can access AWS services and what actions they can perform.

With Terraform, IAM infrastructure can be defined in configuration files, version-controlled, and deployed consistently.

## Technology Stack

- **Cloud Provider:** Amazon Web Services (AWS)
- **Infrastructure as Code:** Terraform
- **Provider:** AWS Terraform Provider
- **Version Control:** Git and GitHub

## Repository Structure

```text
Terraform_IAM/
│
├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
└── README.md
```

| File | Purpose |
|---|---|
| `main.tf` | Main Terraform configuration and infrastructure resource definitions |
| `provider.tf` | AWS provider configuration |
| `variables.tf` | Input variables used by the configuration |
| `outputs.tf` | Outputs exposed after Terraform deployment |
| `README.md` | Project documentation |

## Prerequisites

Before using this project, make sure you have:

- An AWS account
- Terraform installed
- AWS CLI installed
- AWS credentials configured
- Basic understanding of AWS IAM

## AWS Credentials Configuration

Configure your AWS credentials using the AWS CLI:

```bash
aws configure
```

Provide the following information when prompted:

```text
AWS Access Key ID
AWS Secret Access Key
Default region name
Default output format
```

Use an IAM identity with only the permissions required to deploy the Terraform configuration.

## Deployment

### 1. Clone the Repository

```bash
git clone https://github.com/devhassan65/Terraform_IAM.git
```

### 2. Navigate to the Project Directory

```bash
cd Terraform_IAM
```

### 3. Initialize Terraform

```bash
terraform init
```

### 4. Validate Configuration

```bash
terraform validate
```

### 5. Review the Execution Plan

```bash
terraform plan
```

Review the proposed changes before applying them.

### 6. Apply Configuration

```bash
terraform apply
```

Type `yes` when Terraform asks for confirmation.

## Verify Deployment

After deployment, verify the resources in the AWS Management Console.

For IAM-related resources, open:

**AWS Console → IAM**

Check that the resources created by the Terraform configuration match the expected configuration.

You can also inspect Terraform outputs:

```bash
terraform output
```

## Cleanup

To remove the infrastructure created by this project:

```bash
terraform destroy
```

Review the proposed deletion before confirming.

## Security Best Practices

- Follow the principle of least privilege.
- Avoid hardcoding AWS access keys or secret credentials.
- Never commit sensitive information to GitHub.
- Use IAM policies that grant only the required permissions.
- Review Terraform plans before applying changes.
- Protect Terraform state files because they may contain sensitive information.

## Learning Outcomes

This project provides practical experience with:

- Terraform configuration and workflow
- AWS provider configuration
- Infrastructure as Code principles
- Managing AWS infrastructure through Terraform
- Input variables and output values
- Deploying and cleaning up cloud resources

- GitHub: [devhassan65](https://github.com/devhassan65)
- LinkedIn: [Hassan Zia](https://linkedin.com/in/hassan-zia-29b5b93b)
