
variable "environment" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "ssh_cidr" {
  type        = string
  description = "Trusted IP range allowed to access SSH"
}
