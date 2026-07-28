terraform {
  backend "s3" {
    bucket       = "terraform-statefile-devops-2026-bucket"
    key          = "environments/rds/rds.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
