
resource "aws_vpc" "b" {
  cidr_block = var.vpc_b_cidr
  tags       = { Name = "lab-vpc-b" }
}

resource "aws_subnet" "b" {
  vpc_id            = aws_vpc.b.id
  cidr_block        = "10.1.1.0/24"
  availability_zone = data.aws_availability_zones.available.names[0]
  tags              = { Name = "lab-b-subnet" }
}

resource "aws_vpc_peering_connection" "a_to_b" {
  vpc_id      = aws_vpc.main.id
  peer_vpc_id = aws_vpc.b.id
  auto_accept = true
  tags        = { Name = "lab-peering" }
}

resource "aws_route_table" "b" {
  vpc_id = aws_vpc.b.id

  route {
    cidr_block                = var.vpc_cidr
    vpc_peering_connection_id = aws_vpc_peering_connection.a_to_b.id
  }

  tags = { Name = "lab-b-rt" }
}

resource "aws_route_table_association" "b" {
  subnet_id      = aws_subnet.b.id
  route_table_id = aws_route_table.b.id
}

resource "aws_security_group" "b" {
  name   = "lab-b-sg"
  vpc_id = aws_vpc.b.id
  tags   = { Name = "lab-b-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "b_icmp_from_a" {
  security_group_id = aws_security_group.b.id
  cidr_ipv4         = var.vpc_cidr
  ip_protocol       = "icmp"
  from_port         = -1
  to_port           = -1
}

resource "aws_instance" "b" {
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.b.id
  vpc_security_group_ids      = [aws_security_group.b.id]
  associate_public_ip_address = false

  metadata_options {
    http_tokens = "required"
  }

  tags = { Name = "lab-b-instance" }

}
