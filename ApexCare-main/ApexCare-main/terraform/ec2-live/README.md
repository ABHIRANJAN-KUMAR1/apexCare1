# ApexCare Live AWS EC2 Deployment (Terraform IaC)

This Terraform configuration launches an Ubuntu 24.04 EC2 instance in `ap-south-1`, automatically installs Docker, Java 17, and Maven, clones `ABHIRANJAN-KUMAR1/apexCare1`, compiles all microservice JARs, and starts the full 7-container ApexCare stack.

## Steps to Deploy on AWS

1. Configure AWS CLI credentials:
   ```powershell
   aws configure
   ```
   *(Enter AWS Access Key ID, Secret Access Key, default region `ap-south-1`, output `json`.)*

2. Initialize and apply Terraform:
   ```powershell
   cd terraform\ec2-live
   terraform init
   terraform apply -auto-approve
   ```

3. Wait ~5 minutes for EC2 `user_data` to finish building JARs and starting all 7 containers, then access the output URLs (`api_gateway_url`, `eureka_dashboard_url`, `swagger_*_url`).

4. Clean up after demonstration to avoid ongoing charges:
   ```powershell
   terraform destroy -auto-approve
   ```
