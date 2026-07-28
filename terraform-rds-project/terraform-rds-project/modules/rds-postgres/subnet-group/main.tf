resource "aws_db_subnet_group" "this" {
  name        = "${var.environment}-${var.name}"
  description = "DB subnet group for ${var.environment} RDS Postgres instances"
  subnet_ids  = var.subnet_ids

  tags = merge(
    var.tags,
    {
      Name        = "${var.environment}-${var.name}"
      Environment = var.environment
    }
  )
}
