output "environment_vpc_id" {
  value       = module.vpc.vpc_id
  description = "The ID of the managed VPC"
}

output "web_server_public_ip" {
  value       = module.ec2.public_ip
  description = "The public IP address of the deployed EC2 server"
}