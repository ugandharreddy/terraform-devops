aws_region  = "us-east-1"
environment = "dev"

tags = {
  Project = "attrahealthcare"
  Team    = "devops"
}

# --- Networking ---
# Replace with your actual VPC subnet IDs (2+ AZs) and security group ID(s)
db_subnet_ids             = ["subnet-050b1cbf660bd1377", "subnet-05da361fcf22ea089"]
db_vpc_security_group_ids = ["sg-05afacbf6ea3e97e3"]
db_publicly_accessible    = true

# --- Parameter group ---
db_parameter_group_family = "postgres16"
db_parameters = [
  {
    name  = "log_min_duration_statement"
    value = "500"
  },
  {
    name  = "log_connections"
    value = "1"
  }
]

# --- DB instance ---
db_identifier      = "postgres-db"
db_engine_version  = "16.4"
db_instance_class  = "db.t3.micro"

db_allocated_storage     = 20
db_max_allocated_storage = 100
db_storage_type          = "gp2"
db_storage_encrypted     = true

db_name             = "appdb"
db_port             = 5432
db_master_username  = "postgres"
db_manage_master_password = true

db_multi_az = false

db_backup_retention_period = 0
db_backup_window            = "03:00-04:00"
db_maintenance_window       = "sun:04:30-sun:05:30"

# Relaxed for dev - tighten these for staging/prod
db_deletion_protection = false
db_skip_final_snapshot = true
db_apply_immediately   = true

db_performance_insights_enabled = true
db_monitoring_interval          = 0
