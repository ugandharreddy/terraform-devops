resource "aws_db_parameter_group" "this" {
  name        = "${var.environment}-${var.name}"
  family      = var.family
  description = "Postgres parameter group for ${var.environment}"

  dynamic "parameter" {
    for_each = var.parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = lookup(parameter.value, "apply_method", "immediate")
    }
  }

  tags = merge(
    var.tags,
    {
      Name        = "${var.environment}-${var.name}"
      Environment = var.environment
    }
  )

  # Parameter groups can't be updated in-place if a parameter requires
  # replacement of the group itself (e.g. changing 'family') - create the
  # new one before destroying the old one to avoid downtime.
  lifecycle {
    create_before_destroy = true
  }
}
