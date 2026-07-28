# Master password is generated and stored in Secrets Manager rather than
# passed in as a plain variable, so it never lands in state as visible
# plaintext in a variable file or in version control.
resource "random_password" "master" {
  count            = var.manage_master_password ? 0 : 1
  length           = 20
  special          = true
  override_special = "!#$%^&*()-_=+[]{}<>:?"
}

resource "aws_secretsmanager_secret" "db_credentials" {
  count                   = var.manage_master_password ? 0 : 1
  name                    = "${var.environment}/${var.identifier}/db-credentials"
  description             = "Master credentials for ${var.identifier} RDS instance"
  recovery_window_in_days = var.secret_recovery_window_in_days

  tags = merge(
    var.tags,
    { Environment = var.environment }
  )
}

resource "aws_secretsmanager_secret_version" "db_credentials" {
  count     = var.manage_master_password ? 0 : 1
  secret_id = aws_secretsmanager_secret.db_credentials[0].id
  secret_string = jsonencode({
    username = var.master_username
    password = random_password.master[0].result
    engine   = "postgres"
    host     = aws_db_instance.this.address
    port     = aws_db_instance.this.port
    dbname   = var.db_name
  })
}

resource "aws_db_instance" "this" {
  identifier = "${var.environment}-${var.identifier}"

  # Engine
  engine         = "postgres"
  engine_version = var.engine_version
  instance_class = var.instance_class

  # Storage
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = var.storage_type
  storage_encrypted     = var.storage_encrypted
  kms_key_id            = var.kms_key_id

  # Database
  db_name  = var.db_name
  port     = var.port

  # Auth - either let AWS manage the master password in Secrets Manager
  # (manage_master_password = true), or fall back to a Terraform-generated
  # password stored in a Secrets Manager secret above
  username                   = var.master_username
  manage_master_user_password = var.manage_master_password
  password                    = var.manage_master_password ? null : random_password.master[0].result

  # Networking
  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = var.vpc_security_group_ids
  publicly_accessible    = var.publicly_accessible
  multi_az                = var.multi_az

  # Parameter / option groups
  parameter_group_name = var.parameter_group_name

  # Backups
  backup_retention_period = var.backup_retention_period
  backup_window            = var.backup_window
  maintenance_window       = var.maintenance_window
  copy_tags_to_snapshot    = true

  # Deletion protection / lifecycle
  deletion_protection      = var.deletion_protection
  skip_final_snapshot      = var.skip_final_snapshot
  final_snapshot_identifier = var.skip_final_snapshot ? null : "${var.environment}-${var.identifier}-final-snapshot"

  # Monitoring
  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports
  performance_insights_enabled    = var.performance_insights_enabled
  monitoring_interval             = var.monitoring_interval
  monitoring_role_arn             = var.monitoring_interval > 0 ? aws_iam_role.enhanced_monitoring[0].arn : null

  apply_immediately = var.apply_immediately

  tags = merge(
    var.tags,
    {
      Name        = "${var.environment}-${var.identifier}"
      Environment = var.environment
    }
  )

  lifecycle {
    # Password/username changes to an existing instance are typically done
    # via Secrets Manager rotation, not by re-running plan/apply with a new
    # random_password - ignore drift here so a `terraform apply` never
    # accidentally forces a password reset.
    ignore_changes = [password]
  }
}

# Required only when monitoring_interval > 0 (Enhanced Monitoring)
resource "aws_iam_role" "enhanced_monitoring" {
  count = var.monitoring_interval > 0 ? 1 : 0
  name  = "${var.environment}-${var.identifier}-rds-monitoring-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = "monitoring.rds.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "enhanced_monitoring" {
  count      = var.monitoring_interval > 0 ? 1 : 0
  role       = aws_iam_role.enhanced_monitoring[0].name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
}
