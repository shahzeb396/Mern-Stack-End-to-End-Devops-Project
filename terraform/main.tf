provider "aws" {
  region = var.region
}

# -------------------
# VPC
# -------------------
resource "aws_vpc" "main" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "${var.environment}-vpc"
  }
}

# -------------------
# Subnets
# -------------------
resource "aws_subnet" "public1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr1
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1a"
  tags = { Name = "${var.environment}-public1" }
}

resource "aws_subnet" "public2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.public_subnet_cidr2
  map_public_ip_on_launch = true
  availability_zone       = "eu-north-1b"
  tags = { Name = "${var.environment}-public2" }
}

resource "aws_subnet" "private1" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidr1
  availability_zone = "eu-north-1a"
  tags = { Name = "${var.environment}-private1" }
}

resource "aws_subnet" "private2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.private_subnet_cidr2
  availability_zone = "eu-north-1b"
  tags = { Name = "${var.environment}-private2" }
}

# -------------------
# Internet Gateway
# -------------------
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id
  tags = { Name = "${var.environment}-igw" }
}

# -------------------
# Route Table
# -------------------
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
  tags = { Name = "${var.environment}-route" }
}

resource "aws_route_table_association" "public1_assoc" {
  subnet_id      = aws_subnet.public1.id
  route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "public2_assoc" {
  subnet_id      = aws_subnet.public2.id
  route_table_id = aws_route_table.public.id
}

# -------------------
# Security Group
# -------------------
resource "aws_security_group" "main" {
  name        = "${var.environment}-sg"
  description = "Allow inbound/outbound"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.allowed_cidr]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = [var.allowed_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "${var.environment}-sg" }
}

# -------------------
# Auto-generated SSH key
# -------------------
resource "tls_private_key" "myappmern_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "myappmern_key" {
  key_name   = "${var.environment}-key"
  public_key = tls_private_key.myappmern_key.public_key_openssh
}
resource "local_file" "save_key" {
  content  = tls_private_key.myappmern_key.private_key_pem
  filename = "${path.module}/${var.environment}-key.pem"
}

# -------------------
# EC2 Instance
# -------------------
resource "aws_instance" "myappmern" {
  ami                    = "ami-0aa78f446b4499266"
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public1.id
  vpc_security_group_ids = [aws_security_group.main.id]
  key_name               = aws_key_pair.myappmern_key.key_name
  tags = { Name = "${var.environment}-ec2" }
}

# -------------------
# S3 Bucket
# -------------------
resource "aws_s3_bucket" "myappmern" {
  bucket = var.s3_bucket_name
  tags   = { Name = "${var.environment}-bucket" }
}


# -------------------
# DB Subnet Group
# -------------------
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "${var.environment}-db-subnet-group"
  subnet_ids = [aws_subnet.private1.id, aws_subnet.private2.id]
}

# -------------------
# RDS Instance
# -------------------
resource "aws_db_instance" "myappmern" {
  identifier              = "${var.environment}-db"
  engine                  = var.db_engine
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  db_name = var.db_name
  username                = var.db_username
  password                = var.db_password
  skip_final_snapshot     = false
  vpc_security_group_ids  = [aws_security_group.main.id]
  db_subnet_group_name    = aws_db_subnet_group.db_subnet_group.name
  publicly_accessible     = false
  multi_az                = true
  tags = { Name = "${var.environment}-db" }
}

# -------------------
# ECR Repository
# -------------------
resource "aws_ecr_repository" "myappmern" {
  name = var.ecr_repo_name
}

# -------------------
# CloudWatch Log Group
# -------------------
resource "aws_cloudwatch_log_group" "main" {
  count = var.enable_cloudwatch ? 1 : 0
  name  = "/aws/${var.environment}/logs"
}
