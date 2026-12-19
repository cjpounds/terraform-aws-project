output "vpc_id" {
  value = aws_vpc.main.id

}

output "public_subnet_id" {
  value = aws_subnet.public.id

}

output "private_subnet_id" {
  value = aws_subnet.private.id

}

output "public_route_table_id" {
  value = aws_route_table.public.id
}

output "nat_public_ip" {
  value = aws_eip.nat.public_ip
}

output "public_instance_id" {
  value = aws_instance.public.id
}

output "public_instance_ip" {
  value = aws_instance.public.public_ip
}

output "private_instance_id" {
  value = aws_instance.private.id
}

output "private_instance_ip" {
  value = "aws_instance.private.private_ip"
}

output "vpc_b_instance_ip" {
  value = aws_instance.b.private_ip
}
