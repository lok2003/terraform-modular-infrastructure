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
