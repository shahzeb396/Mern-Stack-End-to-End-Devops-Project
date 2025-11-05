variable "region" {
  description = "AWS region"
  default     = "eu-north-1"
}

variable "environment" {
  description = "Environment Name"
  default     = "dev"
}

variable "vpc_cidr" {
  description = "VPC CIDR for Project"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr1" {
  description = "Public subnet CIDR 1"
  default     = "10.0.1.0/24"
}

variable "public_subnet_cidr2" {
  description = "Public subnet CIDR 2"
  default     = "10.0.11.0/24"
}

variable "private_subnet_cidr1" {
  description = "Private subnet CIDR 1"
  default     = "10.0.2.0/24"
}

variable "private_subnet_cidr2" {
  description = "Private subnet CIDR 2"
  default     = "10.0.12.0/24"
}

variable "allowed_cidr" {
  description = "Allowed CIDR for security groups"
  default     = "0.0.0.0/0"
}

variable "instance_type" {
  description = "EC2 instance type"
  default     = "t3.micro"
}

variable "db_engine" {
  description = "Database engine"
  default     = "postgres"
}

variable "db_name" {
  description = "Database name"
  default     = "mymernapp"
}

variable "db_username" {
  description = "Database username (not reserved)"
  default     = "merndbuser"
}

variable "db_password" {
  description = "Database password (sensitive)"
  sensitive   = true
}

variable "ecr_repo_name" {
  description = "ECR repository name"
  default     = "myappmern"
}

variable "s3_bucket_name" {
  description = "S3 bucket name"
  default     = "myappmern-bucket-0001"
}


variable "enable_cloudwatch" {
  description = "Enable CloudWatch monitoring"
  type        = bool
  default     = true
}
