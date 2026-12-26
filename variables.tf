variable "environment" {
  description = "Deployment environment name"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for each environment"
  type        = string
}

variable "bucket_suffix" {
  description = "Suffix for the S3 bucket name"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
  default     = "ap-south-1a"
}

variable "ssh_cidr" {
  description = "Trusted public IP"
  type        = string
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "multi-env-terraform"
}