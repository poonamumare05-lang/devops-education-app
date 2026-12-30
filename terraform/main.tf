
# =====================================================
# VPC
# =====================================================

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.0.0"

  name = "eks-vpc"
  cidr = "10.0.0.0/16"

  azs = [
    "ap-south-1a",
    "ap-south-1b"
  ]

  public_subnets = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  enable_nat_gateway     = false
  map_public_ip_on_launch = true

  tags = {
    Environment = "dev"
    Project     = "java-devops"
  }
}


# =====================================================
# EC2 SECURITY GROUP
# =====================================================

resource "aws_security_group" "devops_sg" {

  name        = "devops-sg1"
  description = "Security group for EC2"
  vpc_id      = module.vpc.vpc_id

  # SSH access
  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Jenkins access
  ingress {
    description = "Jenkins access"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # SonarQube access
  ingress {
    description = "SonarQube access"
    from_port   = 9000
    to_port     = 9000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound internet access
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "devops-sg1"
  }
}


# =====================================================
# EC2 INSTANCE
# =====================================================

resource "aws_instance" "devops_server" {

  ami           = "ami-083cf4acad89c8905"
  instance_type = "c7i-flex.large"
  key_name      = "jenkinsKP"

  # Launch EC2 in first public subnet
  subnet_id = module.vpc.public_subnets[0]

  associate_public_ip_address = true

  vpc_security_group_ids = [
    aws_security_group.devops_sg.id
  ]

  root_block_device {
    volume_size           = 28
    volume_type           = "gp3"
    delete_on_termination = true
  }

  tags = {
    Name        = "java-devops-server"
    Environment = "dev"
  }
}


