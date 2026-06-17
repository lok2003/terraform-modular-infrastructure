resource "aws_security_group" "doc_sg" {
  vpc_id = var.vpc_id
  name   = var.sg.name
  tags = {
    Name = var.sg.name
  }
}

resource "aws_vpc_security_group_ingress_rule" "name" {
  security_group_id = aws_security_group.doc_sg.id
  count             = length(var.sg.ingress_rules)
  from_port         = var.sg.ingress_rules[count.index].from_port
  to_port           = var.sg.ingress_rules[count.index].to_port
  ip_protocol       = var.sg.ingress_rules[count.index].ip_protocol
  cidr_ipv4         = var.sg.ingress_rules[count.index].cidr_ipv4
  tags = {
    Name = var.sg.ingress_rules[count.index].name
  }
}

resource "aws_vpc_security_group_egress_rule" "name" {
  from_port         = -1
  to_port           = -1
  ip_protocol       = "-1"
  cidr_ipv4         = "0.0.0.0/0"
  security_group_id = aws_security_group.doc_sg.id
  tags = {
    Name = "Outbound"
  }
}
