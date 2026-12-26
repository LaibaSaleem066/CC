# Assignment 02 — High-Availability Nginx Load Balancer on AWS

## Objective
Design, provision, operate, document, and tear down a high-availability Nginx reverse proxy and load-balancing stack on AWS using Terraform.

## Submission Structure
- `README.md` — High-level assignment overview
- `Assignment02_Solution.pdf` — Final report with required evidence
- `project/` — Terraform configuration, `scripts/health_check.sh`, and `project/README.md`
- `screenshots/` — Required and bonus verification screenshots

## Architecture Summary
Internet -> Internet Gateway -> Public Subnet (10.0.10.0/24) -> Nginx Proxy/LB (54.252.214.198) -> web-1 (primary), web-2 (primary), web-3 (backup)

## Quick Reference
- Detailed setup, modules, rate limiting, health checks, and teardown notes are in `project/README.md`.
