#!/usr/bin/env bash
set -e

echo "=== 1/2 Building all ApexCare Microservice JARs ==="
mvn clean package -DskipTests -B

echo "=== 2/2 Starting all 7 Docker Containers (PostgreSQL, Eureka, Gateway, Auth, Patient, Appointment, Billing) ==="
docker compose up -d --build

echo ""
echo "=== ApexCare Cloud Stack Started! ==="
docker compose ps
