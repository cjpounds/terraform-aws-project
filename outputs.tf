output "bucket_arn" {
  value = aws_s3_bucket.practice.arn
}

output "instance_id" {
  value = aws_instance.practice.id
}

output "instance_public_ip" {
  value = aws_instance.practice.public_ip
}
