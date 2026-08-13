output "instance_id" {
  description = "CloudPress EC2 instance ID."
  value       = aws_instance.cloudpress.id
}

output "public_ip" {
  description = "CloudPress public IPv4 address."
  value       = aws_instance.cloudpress.public_ip
}

output "public_dns" {
  description = "CloudPress public DNS name."
  value       = aws_instance.cloudpress.public_dns
}

output "wordpress_url" {
  description = "WordPress HTTP URL."
  value       = "http://${aws_instance.cloudpress.public_ip}/"
}
