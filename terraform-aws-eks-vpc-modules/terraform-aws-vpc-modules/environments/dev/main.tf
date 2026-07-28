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

# --- EKS Cluster ---
module "eks" {
  source = "../../modules/eks"

  environment        = var.environment
  cluster_name       = var.cluster_name
  kubernetes_version = var.kubernetes_version
  vpc_id             = module.vpc.vpc_id

  # Control plane ENIs span both public and private subnets
  cluster_subnet_ids = concat(module.subnets.public_subnet_ids, module.subnets.private_subnet_ids)

  # Worker nodes run in private subnets
  node_subnet_ids = module.subnets.private_subnet_ids

  endpoint_private_access = var.endpoint_private_access
  endpoint_public_access  = var.endpoint_public_access
  public_access_cidrs     = var.public_access_cidrs

  node_capacity_type   = var.node_capacity_type
  node_instance_types  = var.node_instance_types
  node_disk_size       = var.node_disk_size
  node_desired_size    = var.node_desired_size
  node_min_size        = var.node_min_size
  node_max_size        = var.node_max_size

  depends_on = [module.nat_gateway, module.route_tables]
}
