variable "subnet_id" {
  type = string
}

variable "security_group_id" {
  type = string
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