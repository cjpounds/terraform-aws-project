resource "aws_security_group" "lab" {
  name   = "lab-sg"
  vpc_id = aws_vpc.main.id
  tags   = { Name = "lab-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "icmp_from_vpc" {
  security_group_id = aws_security_group.lab.id
  cidr_ipv4         = var.vpc_cidr
  ip_protocol       = "icmp"
  from_port         = -1
  to_port           = -1
}

resource "aws_vpc_security_group_egress_rule" "all_out" {
  security_group_id = aws_security_group.lab.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"

}
