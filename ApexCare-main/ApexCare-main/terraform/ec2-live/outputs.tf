output "ec2_public_ip" {
  description = "Public IP address of the ApexCare AWS EC2 server"
  value       = aws_instance.apexcare_server.public_ip
}

output "api_gateway_url" {
  description = "Live AWS API Gateway URL for Postman"
  value       = "http://${aws_instance.apexcare_server.public_ip}:8085"
}

output "eureka_dashboard_url" {
  description = "Live AWS Eureka Service Discovery Dashboard"
  value       = "http://${aws_instance.apexcare_server.public_ip}:8761"
}

output "swagger_auth_url" {
  description = "Live AWS Auth Service Swagger UI"
  value       = "http://${aws_instance.apexcare_server.public_ip}:8081/swagger-ui/index.html"
}

output "swagger_patient_url" {
  description = "Live AWS Patient Service Swagger UI"
  value       = "http://${aws_instance.apexcare_server.public_ip}:8082/swagger-ui/index.html"
}

output "swagger_appointment_url" {
  description = "Live AWS Appointment & AI Triage Swagger UI"
  value       = "http://${aws_instance.apexcare_server.public_ip}:8083/swagger-ui/index.html"
}

output "swagger_billing_url" {
  description = "Live AWS Billing Service Swagger UI"
  value       = "http://${aws_instance.apexcare_server.public_ip}:8084/swagger-ui/index.html"
}
