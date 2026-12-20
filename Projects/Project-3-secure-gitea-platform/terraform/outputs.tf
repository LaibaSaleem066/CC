output "gitea_public_ip" {
  description = "Public IP address of the Gitea EC2 server"
  value       = aws_instance.gitea_server.public_ip
}

output "gitea_url" {
  description = "URL to access Gitea Web UI"
  value       = "http://${aws_instance.gitea_server.public_ip}:3000"
}

output "s3_backup_bucket" {
  description = "S3 bucket name for Gitea backups"
  value       = aws_s3_bucket.gitea_backups.bucket
}
