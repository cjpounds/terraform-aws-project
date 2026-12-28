resource "aws_security_group" "jump" {
  name        = "tomcat-jump-sg"
  description = "Jump server"
  vpc_id      = aws_vpc.main.id
  tags        = { Name = "tomcat-jump-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "jump_ssh" {
  security_group_id = aws_security_group.jump.id
  cidr_ipv4         = var.admin_cidr
  ip_protocol       = "tcp"
  from_port         = 22
  to_port           = 22
  description       = "SSH from admin IP"
}

resource "aws_vpc_security_group_egress_rule" "jump_all_out" {
  security_group_id = aws_security_group.jump.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

resource "aws_security_group" "app" {
  name        = "tomcat-app-sg"
  description = "Tomcat app servers"
  vpc_id      = aws_vpc.main.id
  tags        = { Name = "tocat-app-sg" }
}

resource "aws_vpc_security_group_ingress_rule" "app_http_from_nlb" {
  count             = length(var.public_subnet_cidrs)
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = var.public_subnet_cidrs[count.index]
  ip_protocol       = "tcp"
  from_port         = 8080
  to_port           = 8080
  description       = "Tomcat from load balancer subnets"
}

resource "aws_vpc_security_group_ingress_rule" "app_ssh_from_jump" {
  security_group_id            = aws_security_group.app.id
  referenced_security_group_id = aws_security_group.jump.id
  ip_protocol                  = "tcp"
  from_port                    = 22
  to_port                      = 22
  description                  = "SSH from jump server"
}

resource "aws_vpc_security_group_egress_rule" "app_all_out" {
  security_group_id = aws_security_group.app.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}
