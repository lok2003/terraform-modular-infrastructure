
output "key_pair" {
  value = aws_key_pair.key.key_name
}

output "instance_id" {
  value = aws_instance.docker.id
}

output "public_ip" {
  value = aws_instance.docker.public_ip
}

output "private_ip" {
  value = aws_instance.docker.private_ip
}

output "ssh_command" {
  value = "ssh -i ~/.ssh/id_ed25519 ubuntu@${aws_instance.docker.public_ip}"
}