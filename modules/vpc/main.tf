resource "aws_vpc" "doc_vpc" {
  cidr_block = var.vpc.cidr_block
  tags = {
    Name = var.vpc.name
  }
}

resource "aws_route_table" "public_route" {
  vpc_id = aws_vpc.doc_vpc.id
  tags = {
    Name = "doc_pub_route"
  }
}

resource "aws_route_table" "private_route" {
  vpc_id = aws_vpc.doc_vpc.id
  tags = {
    Name = "doc_private"
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.doc_vpc.id
  tags = {
    Name = "doc-igw"
  }
}

resource "aws_route" "igw_route_pub" {
  destination_cidr_block = "0.0.0.0/0"
  route_table_id         = aws_route_table.public_route.id
  gateway_id             = aws_internet_gateway.igw.id
}

resource "aws_subnet" "public_subnet" {
  vpc_id                  = aws_vpc.doc_vpc.id
  count                   = length(var.pub_subnet)
  cidr_block              = var.pub_subnet[count.index].cidr_block
  map_public_ip_on_launch = var.pub_subnet[count.index].map_public_ip_on_launch
  availability_zone       = var.pub_subnet[count.index].availability_zone
  tags = {
    Name = var.pub_subnet[count.index].name
  }
}

resource "aws_subnet" "private_subnet" {
  vpc_id                  = aws_vpc.doc_vpc.id
  count                   = length(var.pri_subnet)
  cidr_block              = var.pri_subnet[count.index].cidr_block
  map_public_ip_on_launch = var.pri_subnet[count.index].map_public_ip_on_launch
  availability_zone       = var.pri_subnet[count.index].availability_zone
  tags = {
    Name = var.pri_subnet[count.index].name
  }
}

resource "aws_route_table_association" "public" {
  count          = length(var.pub_subnet)
  subnet_id      = aws_subnet.public_subnet[count.index].id
  route_table_id = aws_route_table.public_route.id
}
resource "aws_route_table_association" "private" {
  count          = length(var.pri_subnet)
  subnet_id      = aws_subnet.private_subnet[count.index].id
  route_table_id = aws_route_table.private_route.id
}

resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

resource "aws_nat_gateway" "public_nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public_subnet[0].id
  depends_on    = [aws_internet_gateway.igw]
  tags = {
    Name = "public_NAT"
  }
}

resource "aws_route" "nat_route" {
  route_table_id         = aws_route_table.private_route.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.public_nat.id
}