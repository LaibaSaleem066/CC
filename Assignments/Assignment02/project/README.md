# Assignment 02 — High-Availability Nginx Load Balancer on AWS

## Architecture Overview
Internet -> Internet Gateway -> Public Subnet (10.0.10.0/24) -> Nginx Proxy/LB (54.252.214.198) -> web-1 (10.0.10.141), web-2 (10.0.10.214), web-3 (10.0.10.234, backup)

## Prerequisites
- Terraform CLI and AWS CLI configured
- SSH key (~/.ssh/id_ed25519) and TLS certificate for lab verification

## Deployment Instructions
- terraform init
- terraform plan
- terraform apply

## Root main.tf, VPC & Networking Module
- Root main.tf creates the VPC and passes its VPC ID and default route table ID to the networking module.
- The public subnet routes internet traffic (0.0.0.0/0) through the Internet Gateway.

## Module Inputs, Outputs & Security Groups
- Inputs/Outputs: region, environment prefix, CIDRs, instance IDs/IPs, Nginx public IP.
- Security groups: Nginx allows 80/443 (and SSH from admin); backends allow 80 from Nginx/VPC with restricted SSH.

## Backend Config, Rate Limiting, Errors & Health Checks
- Backends: web-1 (primary), web-2 (primary), web-3 (backup).
- Rate limit: 2r/s zone, burst=3 nodelay, HTTP 429.
- Custom errors: 404, 502, 503 with proxy_intercept_errors on.
- Health script: project/scripts/health_check.sh deployed to /usr/local/bin/health_check.sh (30s interval).

## Tests, Logs & Troubleshooting
- Logs: /var/log/nginx/access.log, /var/log/nginx/error.log, /var/log/backend_health.log.
- Backup test proves automatic failover to web-3 when web-1 and web-2 are unavailable.
- Limitation: a single Nginx proxy in one Availability Zone is a single point of failure if that AZ fails.
