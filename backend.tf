terraform {
  backend "s3" {
    bucket       = "multi-env-terraform-state-2026-rg"
    key          = "terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}