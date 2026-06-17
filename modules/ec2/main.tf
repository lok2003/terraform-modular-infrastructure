resource "aws_key_pair" "key" {
  public_key = file(var.key_aws.public_key)
  key_name   = var.key_aws.key_name
}

data "aws_ami" "ubuntu" {
  most_recent = true
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "docker" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type.name
  vpc_security_group_ids      = [var.security_group_id]
  key_name                    = aws_key_pair.key.key_name
  subnet_id                   = var.subnet_id
  associate_public_ip_address = true
  tags = {
    Name = "docker"
  }

  user_data = <<-EOF
  #!/bin/bash
  curl -fsSL https://get.docker.com -o install-docker.sh
  sh install-docker.sh
  usermod -aG docker ubuntu
  EOF
}