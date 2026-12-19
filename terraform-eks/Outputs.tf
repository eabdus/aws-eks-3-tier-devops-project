output "jump_server_public_ip" {
  description = "Public ip bastion host"
  value       = module.ec2_instance.public_ip
}