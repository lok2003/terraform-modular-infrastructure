variable "vpc" {
  type = object({
    name       = string
    cidr_block = string
  })
}

variable "pub_subnet" {
  type = list(object({
    name                    = string
    cidr_block              = string
    availability_zone       = string
    map_public_ip_on_launch = bool
  }))
}

variable "pri_subnet" {
  type = list(object({
    name                    = string
    cidr_block              = string
    map_public_ip_on_launch = bool
    availability_zone       = string
  }))
}

variable "sg" {
  type = object({
    name = string
    ingress_rules = list(object({
      name        = string
      from_port   = number
      to_port     = number
      ip_protocol = string
      cidr_ipv4   = string
    }))
  })
}

variable "key_aws" {
  type = object({
    key_name   = string
    public_key = optional(string, "~/.ssh/id_ed25519.pub")
  })
}

variable "instance_type" {
  type = object({
    name = string
  })
}