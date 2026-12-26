
# Get latest Amazon Linux 2023 AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# VPC Module
module "vpc" {
  source            = "./modules/vpc"
  environment       = var.environment
  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  availability_zone = var.availability_zone
}

# Security Group Module
module "security_group" {
  source = "./modules/security-group"

  environment = var.environment
  vpc_id      = module.vpc.vpc_id
  ssh_cidr    = var.ssh_cidr
}

# EC2 Module
module "ec2" {
  source = "./modules/ec2"

  environment        = var.environment
  ami_id             = data.aws_ami.amazon_linux.id
  instance_type      = var.instance_type
  subnet_id          = module.vpc.subnet_id
  security_group_ids = [module.security_group.security_group_id]
}

# S3 Module
module "s3" {
  source = "./modules/s3"

  project_name  = var.project_name
  environment   = var.environment
  bucket_suffix = var.bucket_suffix
}
resource "terraform_data" "workspace_guard" {
  input = var.environment

  lifecycle {
    precondition {
      condition     = var.environment == terraform.workspace
      error_message = "Workspace name must match the environment variable."
    }
  }
}