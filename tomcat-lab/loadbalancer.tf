resource "aws_lb" "nlb" {
  name                             = "tomcat-nlb"
  internal                         = false
  load_balancer_type               = "network"
  subnets                          = aws_subnet.public[*].id
  enable_cross_zone_load_balancing = true
  enable_deletion_protection       = false
  tags                             = { Name = "tomcat-nlb" }
}

resource "aws_lb_target_group" "app" {
  name                 = "tomcat-app-tg"
  port                 = 8080
  protocol             = "TCP"
  vpc_id               = aws_vpc.main.id
  target_type          = "instance"
  preserve_client_ip   = "false"
  deregistration_delay = 30

  health_check {
    protocol            = "TCP"
    port                = "traffic-port"
    interval            = 10
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }

  tags = { Name = "tomcat-app-tg" }

}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.nlb.arn
  port              = 80
  protocol          = "TCP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.app.arn
  }

}


