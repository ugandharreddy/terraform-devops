aws_region           = "us-east-1"
environment          = "prod"
vpc_cidr             = "10.2.0.0/16"
public_subnet_cidrs  = ["10.2.1.0/24", "10.2.2.0/24"]
private_subnet_cidrs = ["10.2.11.0/24", "10.2.12.0/24"]
azs                  = ["us-east-1a", "us-east-1b"]

# --- EKS ---
cluster_name             = "eks-cluster"
kubernetes_version       = "1.30"
endpoint_private_access  = true
endpoint_public_access   = false
public_access_cidrs      = []
node_capacity_type       = "ON_DEMAND"
node_instance_types      = ["t3.large"]
node_disk_size           = 50
node_desired_size        = 3
node_min_size            = 2
node_max_size            = 6
