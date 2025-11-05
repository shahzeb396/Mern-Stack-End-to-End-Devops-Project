output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = [aws_subnet.public1.id, aws_subnet.public2.id]
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = [aws_subnet.private1.id, aws_subnet.private2.id]
}

output "ec2_public_ip" {
  description = "EC2 Public IP"
  value       = aws_instance.myappmern.public_ip
}

output "rds_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.myappmern.endpoint
}

output "s3_bucket_name" {
  description = "S3 bucket name"
  value       = aws_s3_bucket.myappmern.bucket
}


output "ecr_repo_url" {
  description = "ECR repository URL"
  value       = aws_ecr_repository.myappmern.repository_url
}

output "private_key_pem" {
  description = "Private key for SSH"
  value       = tls_private_key.myappmern_key.private_key_pem
  sensitive   = true
}

output "key_name" {
  description = "EC2 key name"
  value       = aws_key_pair.myappmern_key.key_name
}

output "aws_cloudwatch_log_group" {
  description = "CloudWatch log group (if enabled)"
  value       = var.enable_cloudwatch ? aws_cloudwatch_log_group.main[0].name : "CloudWatch disabled"
}
