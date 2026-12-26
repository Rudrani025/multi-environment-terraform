
resource "aws_instance" "main" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = var.security_group_ids

  tags = {
    Name        = "${var.environment}-ec2"
    Environment = var.environment
    Project     = "Multi-Environment-Terraform"
  }

  lifecycle {
    prevent_destroy = true
  }
}
