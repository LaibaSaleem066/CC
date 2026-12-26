variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "env_prefix" {
  description = "Environment prefix for naming and tagging resources"
  type        = string
}

variable "my_ip" {
  description = "Public IP address (CIDR /32) allowed for SSH access"
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to all security resources"
  type        = map(string)
}
