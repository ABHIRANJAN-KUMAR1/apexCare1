# -----------------------------------------------------------------------------
# ApexCare Cloud Infrastructure - Terraform Outputs
# -----------------------------------------------------------------------------

output "alb_dns_name" {
  description = "Public URL for ApexCare API Gateway via Application Load Balancer"
  value       = "http://${aws_lb.main.dns_name}"
}

output "vpc_id" {
  description = "VPC ID where ApexCare is provisioned"
  value       = aws_vpc.main.id
}

output "rds_endpoint" {
  description = "PostgreSQL Database endpoint address"
  value       = aws_db_instance.postgres.endpoint
}

output "ecs_cluster_name" {
  description = "ECS Fargate Cluster Name"
  value       = aws_ecs_cluster.main.name
}

output "gateway_target_group_arn" {
  description = "API Gateway Target Group ARN"
  value       = aws_lb_target_group.gateway.arn
}
