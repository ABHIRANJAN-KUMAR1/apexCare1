variable "aws_region" {
  description = "AWS Region to deploy ApexCare EC2 server"
  type        = string
  default     = "ap-south-1"
}

variable "instance_type" {
  description = "EC2 instance size (t3.small recommended; t3.micro works with 4GB swap for strict free tier)"
  type        = string
  default     = "t3.small"
}
