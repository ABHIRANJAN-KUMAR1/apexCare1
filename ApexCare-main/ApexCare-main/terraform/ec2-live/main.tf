# -----------------------------------------------------------------------------
# ApexCare Live AWS EC2 + Docker Deployment (Terraform IaC)
# Deploys the complete 7-container ApexCare stack on AWS in ~5 minutes.
# -----------------------------------------------------------------------------

terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Fetch latest official Ubuntu 24.04 LTS AMI in the selected region
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Security Group exposing API Gateway (8085), Eureka (8761), and Swagger/Services (8081-8084)
resource "aws_security_group" "apexcare_ec2_sg" {
  name        = "apexcare-live-ec2-sg"
  description = "Allow HTTP access to ApexCare API Gateway, Eureka, and Swagger UIs"

  ingress {
    description = "API Gateway"
    from_port   = 8085
    to_port     = 8085
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Eureka Service Registry Dashboard"
    from_port   = 8761
    to_port     = 8761
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Microservices & Swagger UI (8081-8084)"
    from_port   = 8081
    to_port     = 8084
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name    = "apexcare-live-ec2-sg"
    Project = "ApexCare"
  }
}

resource "aws_instance" "apexcare_server" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  vpc_security_group_ids      = [aws_security_group.apexcare_ec2_sg.id]
  associate_public_ip_address = true

  root_block_device {
    volume_size = 20
    volume_type = "gp3"
  }

  user_data = <<-EOF
              #!/bin/bash
              set -euxo pipefail
              exec > /var/log/apexcare-setup.log 2>&1

              # 1. Configure 4GB swap so all 7 containers run smoothly
              fallocate -l 4G /swapfile
              chmod 600 /swapfile
              mkswap /swapfile
              swapon /swapfile
              echo '/swapfile none swap sw 0 0' >> /etc/fstab

              # 2. Install Docker, Docker Compose, Git, Java 17, and Maven
              apt-get update -y
              apt-get install -y ca-certificates curl git openjdk-17-jdk maven docker.io docker-compose-v2
              systemctl enable --now docker

              # 3. Clone ApexCare GitHub repository
              mkdir -p /opt/apexcare
              cd /opt/apexcare
              git clone https://github.com/ABHIRANJAN-KUMAR1/apexCare1.git repo
              cd /opt/apexcare/repo/ApexCare-main/ApexCare-main

              # 4. Build all microservice JARs
              mvn clean package -DskipTests -B

              # 5. Memory-tuned JVM options for smooth multi-container execution
              cat <<'YAML' > docker-compose.override.yml
              services:
                eureka-server:
                  environment:
                    - JAVA_TOOL_OPTIONS=-Xms64m -Xmx192m
                api-gateway:
                  environment:
                    - JAVA_TOOL_OPTIONS=-Xms64m -Xmx224m
                auth-service:
                  environment:
                    - JAVA_TOOL_OPTIONS=-Xms64m -Xmx256m
                patient-service:
                  environment:
                    - JAVA_TOOL_OPTIONS=-Xms64m -Xmx256m
                appointment-service:
                  environment:
                    - JAVA_TOOL_OPTIONS=-Xms64m -Xmx256m
                billing-service:
                  environment:
                    - JAVA_TOOL_OPTIONS=-Xms64m -Xmx256m
              YAML

              # 6. Launch all 7 containers
              docker compose up -d --build
              EOF

  tags = {
    Name        = "apexcare-live-microservices"
    Project     = "ApexCare"
    Environment = "cloud-demo"
  }
}
