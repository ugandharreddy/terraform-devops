terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "terraform-statefile-devops-2026-bucket"            # Replace with your global S3 bucket name
    key            = "environments/dev/terraform.tfstate"     # Unique path for the dev environment
    region         = "us-east-1"                              # Your AWS region                   # Optional: For state locking
    encrypt        = true
    use_lockfile   = false                                     # Server-side encryption
  }
}

provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source      = "../../modules/vpc"
  vpc_cidr    = var.vpc_cidr
  environment = var.environment
}

module "subnets" {
  source               = "../../modules/subnets"
  vpc_id               = module.vpc.vpc_id
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  azs                  = var.azs
  environment          = var.environment
}

module "internet_gateway" {
  source      = "../../modules/internet-gateway"
  vpc_id      = module.vpc.vpc_id
  environment = var.environment
}

module "nat_gateway" {
  source           = "../../modules/nat-gateway"
  public_subnet_id = module.subnets.public_subnet_ids[0]
  environment      = var.environment
}

module "route_tables" {
  source             = "../../modules/route-tables"
  vpc_id             = module.vpc.vpc_id
  igw_id             = module.internet_gateway.igw_id
  nat_gw_id          = module.nat_gateway.nat_gw_id
  public_subnet_ids  = module.subnets.public_subnet_ids
  private_subnet_ids = module.subnets.private_subnet_ids
  environment        = var.environment
}

module "network_acl" {
  source            = "../../modules/network-acl"
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.subnets.public_subnet_ids
  environment       = var.environment
}

module "security_group" {
  source      = "../../modules/security-group"
  vpc_id      = module.vpc.vpc_id
  environment = var.environment
}

module "ec2" {
  source            = "../../modules/ec2"
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.subnets.public_subnet_ids[0]
  security_group_id = module.security_group.security_group_id
  environment       = var.environment
}

module "ec2-private" {
  source            = "../../modules/ec2"
  ami_id            = var.ami_id
  instance_type     = var.instance_type
  subnet_id         = module.subnets.private_subnet_ids[0]
  security_group_id = module.security_group.security_group_id
  environment       = var.environment
}