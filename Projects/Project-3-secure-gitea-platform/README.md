# Project 3 – Secure Gitea Collaboration Platform with Backup and Restore

## Overview
A private Gitea collaboration platform deployed on a single AWS EC2 instance using Docker Compose, fronted by Nginx with HTTPS (self-signed TLS), hardened with UFW, and backed up to a private AWS S3 bucket.

## Repository Structure
- `terraform/modules/network` – VPC, public subnet, Internet Gateway, route table, and security groups.
- `terraform/modules/compute` – Tagged EC2 instance and outputs.
- `terraform/modules/backup_bucket` – Private S3 bucket with public access blocked and encryption enabled.
- `ansible/roles/docker` – Installs Docker and Docker Compose.
- `ansible/roles/gitea` – Deploys Gitea stack via Docker Compose with persistent storage.
- `ansible/roles/nginx_tls` – Configures self-signed TLS certificate, Nginx HTTPS reverse proxy, HTTP→HTTPS redirect, and UFW.
- `ansible/roles/backup` – Deploys backup/restore scripts and cron scheduling.
- `compose/` – Docker Compose template/configuration files.
- `scripts/` – `backup-gitea.sh` and `restore-gitea.sh` automation scripts.
- `screenshots/` – Verification screenshots with exact required filenames.
- `docs/` – Architecture diagram and supporting documentation.
- `report/` – Final PDF report (`Project3_<Name>_<RollNumber>.pdf`).
