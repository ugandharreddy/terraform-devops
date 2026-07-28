aws_region           = "us-east-1"
environment          = "dev"
vpc_cidr             = "10.0.0.0/16"
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]
azs                  = ["us-east-1a", "us-east-1b"]

# --- EKS ---
cluster_name             = "eks-cluster"
kubernetes_version       = "1.34"
endpoint_private_access  = true
endpoint_public_access   = true
public_access_cidrs      = ["0.0.0.0/0"]
node_capacity_type       = "ON_DEMAND"
node_instance_types      = ["m7i-flex.large"]
node_disk_size           = 20
node_desired_size        = 2
node_min_size            = 1
node_max_size            = 3
