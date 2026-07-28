terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-statefile-devops-2026-bucket" # Replace with your global S3 bucket name
    key          = "environments/prod/terraform.tfstate"     # Unique path for the prod environment
    region       = "us-east-1"                               # Your AWS region
    encrypt      = true
    use_lockfile = false
  }
}
