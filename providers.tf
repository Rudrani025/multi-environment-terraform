
provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project   = "Multi-Environment-Terraform"
      ManagedBy = "Terraform"
    }
  }
}
