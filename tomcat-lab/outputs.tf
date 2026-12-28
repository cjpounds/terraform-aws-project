output "vpc_id" {
  value = aws_vpc.main.id
}

output "public_subnet_ids" {
  value = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  value = aws_subnet.private[*].id
}

output "app_security_group_id" {
  value = aws_security_group.app.id
}

output "jump_public_ip" {
  value = aws_instance.jump.public_ip
}

output "jump_private_ip" {
  value = aws_instance.jump.private_ip
}


output "nlb_dns_name" {
  value = aws_lb.nlb.dns_name
}

output "asg_name" {
  value = aws_autoscaling_group.app.name
}
