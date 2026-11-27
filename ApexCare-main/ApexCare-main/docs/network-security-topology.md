# Network Security & Subnet Isolation Topology

- Public Subnet: Application Load Balancer only.
- Private App Subnet: Microservices containers (no direct public IPs).
- Private Data Subnet: PostgreSQL RDS accessible only from App Subnet Security Group.
