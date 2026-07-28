variable "environment" {
  type        = string
  description = "Environment name (dev, qa, prod)"
}

variable "cluster_name" {
  type        = string
  description = "Name of the EKS cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "Kubernetes version for the EKS control plane"
  default     = "1.30"
}

variable "vpc_id" {
  type        = string
  description = "VPC ID where the cluster and nodes will be created"
}

variable "cluster_subnet_ids" {
  type        = list(string)
  description = "Subnet IDs attached to the EKS control plane (public + private recommended)"
}

variable "node_subnet_ids" {
  type        = list(string)
  description = "Subnet IDs for the managed node group (private subnets recommended)"
}

variable "endpoint_private_access" {
  type        = bool
  description = "Enable private API server endpoint access"
  default     = true
}

variable "endpoint_public_access" {
  type        = bool
  description = "Enable public API server endpoint access"
  default     = true
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "CIDR blocks allowed to access the public API server endpoint"
  default     = ["0.0.0.0/0"]
}

variable "node_capacity_type" {
  type        = string
  description = "Type of capacity for the node group: ON_DEMAND or SPOT"
  default     = "ON_DEMAND"
}

variable "node_instance_types" {
  type        = list(string)
  description = "EC2 instance types for the managed node group"
  default     = ["t3.medium"]
}

variable "node_disk_size" {
  type        = number
  description = "Disk size (GiB) for worker nodes"
  default     = 20
}

variable "node_desired_size" {
  type        = number
  description = "Desired number of worker nodes"
  default     = 2
}

variable "node_min_size" {
  type        = number
  description = "Minimum number of worker nodes"
  default     = 1
}

variable "node_max_size" {
  type        = number
  description = "Maximum number of worker nodes"
  default     = 3
}

variable "enable_irsa" {
  type        = bool
  description = "Create an IAM OIDC provider for the cluster to support IAM Roles for Service Accounts"
  default     = true
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply to EKS resources"
  default     = {}
}
