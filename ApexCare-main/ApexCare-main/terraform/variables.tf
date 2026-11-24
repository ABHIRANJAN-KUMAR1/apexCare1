# -----------------------------------------------------------------------------
# ApexCare Healthcare Cloud Infrastructure - Terraform Variables
# -----------------------------------------------------------------------------

variable "aws_region" {
  description = "AWS deployment region"
  type        = string
  default     = "ap-south-1" # Mumbai region for low-latency healthcare access
}

variable "environment" {
  description = "Deployment environment (dev, staging, prod)"
  type        = string
  default     = "production"
}

variable "project_name" {
  description = "Project name prefix for tagged resources"
  type        = string
  default     = "apexcare"
}

variable "vpc_cidr" {
  description = "VPC CIDR block"
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability zones for multi-AZ resilience"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b"]
}

variable "db_name" {
  description = "PostgreSQL database name"
  type        = string
  default     = "apexcare"
}

variable "db_username" {
  description = "PostgreSQL master username"
  type        = string
  default     = "postgres"
}

variable "db_password" {
  description = "PostgreSQL master password"
  type        = string
  default     = "postgres"
  sensitive   = true
}

variable "jwt_secret" {
  description = "HMAC SHA-256 JWT signing secret key"
  type        = string
  default     = "apexcare_super_secret_jwt_key_with_at_least_256_bits_length"
  sensitive   = true
}
