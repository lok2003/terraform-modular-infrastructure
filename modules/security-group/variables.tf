variable "vpc_id" {
  type = string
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