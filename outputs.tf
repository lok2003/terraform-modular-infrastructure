output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnet_ids
}

output "private_subnets" {
  value = module.vpc.private_subnet_ids
}

output "security_group_id" {
  value = module.sg.security_group_id
}

output "instance_id" {
  value = module.ec2.instance_id
}

output "instance_public_ip" {
  value = module.ec2.public_ip
}

output "instance_private_ip" {
  value = module.ec2.private_ip
}

output "ssh_format" {
  value = "ssh -i ~/.ssh/id_ed25519 ubuntu@${module.ec2.public_ip}"
}