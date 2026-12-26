resource "aws_key_pair" "deployer" {
  key_name   = "${var.env_prefix}-key"
  public_key = file(pathexpand(var.public_key))

  tags = merge(local.common_tags, {
    Name = "${var.env_prefix}-key"
  })
}

module "networking" {
  source = "./modules/networking"

  vpc_cidr_block    = var.vpc_cidr_block
  subnet_cidr_block = var.subnet_cidr_block
  availability_zone = var.availability_zone
  env_prefix        = var.env_prefix
  common_tags       = local.common_tags
}

module "security" {
  source = "./modules/security"

  vpc_id      = module.networking.vpc_id
  env_prefix  = var.env_prefix
  my_ip       = local.my_ip
  common_tags = local.common_tags
}

module "backend_servers" {
  source   = "./modules/webserver"
  for_each = { for server in var.backend_servers : server.name => server }

  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.networking.subnet_id
  security_group_ids = [module.security.backend_sg_id]
  key_name           = aws_key_pair.deployer.key_name
  server_name        = "${var.env_prefix}-${each.value.name}"
  common_tags        = local.common_tags

  user_data = templatefile("${path.module}/${each.value.script_path}", {
    server_name = each.value.name
    server_role = each.value.name == "web-3" ? "Backup" : "Primary"
  })
}

module "nginx_lb" {
  source = "./modules/webserver"

  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_id          = module.networking.subnet_id
  security_group_ids = [module.security.nginx_sg_id]
  key_name           = aws_key_pair.deployer.key_name
  server_name        = "${var.env_prefix}-nginx-lb"
  common_tags        = local.common_tags

  user_data = templatefile("${path.module}/scripts/nginx-setup.sh", {
    backend_ips = [for s in module.backend_servers : s.private_ip]
  })
}
