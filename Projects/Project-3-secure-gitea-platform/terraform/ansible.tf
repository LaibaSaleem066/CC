resource "local_file" "ansible_inventory" {
  content  = <<-EOT
    [gitea]
    ${aws_instance.gitea_server.public_ip} ansible_user=ubuntu ansible_ssh_private_key_file=/home/laibaubuntu/.ssh/tech-fest-key.pem
  EOT
  filename = "${path.module}/../ansible/inventory.ini"
}

resource "null_resource" "run_ansible" {
  depends_on = [
    aws_instance.gitea_server,
    local_file.ansible_inventory
  ]

  provisioner "local-exec" {
    command = "sleep 30 && ANSIBLE_HOST_KEY_CHECKING=False ansible-playbook -i ../ansible/inventory.ini ../ansible/site.yml"
  }
}
