variable "aws_region" {
  description = "AWS region for Project 3 resources"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Name prefix for all Project 3 resources"
  type        = string
  default     = "secure-gitea-platform"
}

variable "instance_type" {
  description = "EC2 instance type for Gitea server"
  type        = string
  default     = "t2.micro"
}

variable "ssh_allowed_cidr" {
  description = "Your public IP in CIDR format for SSH access (e.g., 203.0.113.10/32)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "key_name" {
  description = "Existing AWS EC2 Key Pair name for SSH access"
  type        = string
}
