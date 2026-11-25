# ApexCare Infrastructure as Code (Terraform)

This directory contains production-ready HashiCorp Terraform manifests for deploying the **ApexCare Healthcare Microservices Platform** on Amazon Web Services (AWS) using **ECS Fargate**, **PostgreSQL RDS**, and **Application Load Balancer (ALB)**.

---

## Architecture Overview

```
                      Internet
                         │
                         ▼
             [Application Load Balancer] (Port 80/443)
                         │
                         ▼
             [Spring Cloud API Gateway] (Port 8085)
                         │
          ┌──────────────┼──────────────┬──────────────┐
          ▼              ▼              ▼              ▼
    [Auth-Service] [Patient-Service] [Appt-Service] [Billing-Service]
      (Port 8081)    (Port 8082)    (Port 8083)    (Port 8084)
          │              │              │              │
          └──────────────┼──────────────┴──────────────┘
                         ▼
             [PostgreSQL 15 RDS (Multi-AZ)]
```

---

## Infrastructure Components

| Component | AWS Resource | Purpose |
|---|---|---|
| **Networking** | `aws_vpc`, `aws_subnet`, `aws_nat_gateway` | Multi-AZ isolated VPC with public/private subnet tiers |
| **Compute** | `aws_ecs_cluster`, `aws_ecs_task_definition` | Serverless container execution with AWS Fargate |
| **Routing** | `aws_lb`, `aws_lb_target_group`, `aws_lb_listener` | Public ingress routing traffic to Spring Cloud Gateway (8085) |
| **Database** | `aws_db_instance` (PostgreSQL 15) | Encrypted, HIPAA-compliant relational storage |
| **Security** | `aws_security_group`, `aws_iam_role` | Least-privilege IAM policies and microservice network isolation |
| **Observability** | `aws_cloudwatch_log_group` | Centralized container logging and health tracking |

---

## Deployment Commands

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Validate Configuration
```bash
terraform validate
```

### 3. Review Execution Plan
```bash
terraform plan -out=tfplan
```

### 4. Deploy Infrastructure
```bash
terraform apply tfplan
```

### 5. Tear Down (Cleanup)
```bash
terraform destroy
```
