module "subnet_group" {
  source      = "../../modules/rds-postgres/subnet-group"
  environment = var.environment
  name        = "rds-subnet-group"
  subnet_ids  = var.db_subnet_ids

  tags = var.tags
}

module "parameter_group" {
  source      = "../../modules/rds-postgres/parameter-group"
  environment = var.environment
  name        = "postgres-params"
  family      = var.db_parameter_group_family
  parameters  = var.db_parameters

  tags = var.tags
}

module "db_instance" {
  source = "../../modules/rds-postgres/db-instance"

  environment    = var.environment
  identifier     = var.db_identifier
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class

  allocated_storage     = var.db_allocated_storage
  max_allocated_storage = var.db_max_allocated_storage
  storage_type           = var.db_storage_type
  storage_encrypted      = var.db_storage_encrypted

  db_name          = var.db_name
  port             = var.db_port
  master_username  = var.db_master_username
  manage_master_password = var.db_manage_master_password

  db_subnet_group_name   = module.subnet_group.name
  vpc_security_group_ids = var.db_vpc_security_group_ids
  publicly_accessible    = var.db_publicly_accessible
  multi_az                = var.db_multi_az

  parameter_group_name = module.parameter_group.name

  backup_retention_period = var.db_backup_retention_period
  backup_window             = var.db_backup_window
  maintenance_window        = var.db_maintenance_window

  deletion_protection = var.db_deletion_protection
  skip_final_snapshot = var.db_skip_final_snapshot

  performance_insights_enabled = var.db_performance_insights_enabled
  monitoring_interval          = var.db_monitoring_interval
  apply_immediately            = var.db_apply_immediately

  tags = var.tags
}

output "db_endpoint" {
  description = "RDS Postgres connection endpoint (address:port)"
  value       = module.db_instance.endpoint
}

output "db_address" {
  description = "RDS Postgres hostname"
  value       = module.db_instance.address
}

output "db_subnet_group_name" {
  value = module.subnet_group.name
}

output "db_parameter_group_name" {
  value = module.parameter_group.name
}

output "db_master_user_secret_arn" {
  description = "Secrets Manager ARN holding the master credentials (AWS-managed or Terraform-managed depending on db_manage_master_password)"
  value       = coalesce(module.db_instance.master_user_secret_arn, module.db_instance.credentials_secret_arn)
}
