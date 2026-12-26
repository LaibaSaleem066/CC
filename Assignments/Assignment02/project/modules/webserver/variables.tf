variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "subnet_id" {
  description = "Public subnet ID"
  type        = string
}

variable "security_group_ids" {
  description = "List of Security Group IDs to attach"
  type        = list(string)
}

variable "key_name" {
  description = "Name of the AWS key pair"
  type        = string
}

variable "user_data" {
  description = "User data script for instance initialization"
  type        = string
}

variable "server_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to the EC2 instance"
  type        = map(string)
}
