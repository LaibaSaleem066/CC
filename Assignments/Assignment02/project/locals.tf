data "http" "my_public_ip" {
  url = "https://checkip.amazonaws.com"
}

locals {
  my_ip = "${chomp(data.http.my_public_ip.response_body)}/32"

  common_tags = {
    Environment = var.env_prefix
    Project     = "CC-Assignment02"
    ManagedBy   = "Terraform"
  }
}
