# --------------------------------------------------------------------
# Secrets Manager Secret
# --------------------------------------------------------------------
resource "aws_secretsmanager_secret" "this" {
  name        = var.secret_name
  description = "Acceso a S3 de naturgy kcrm"

  lifecycle {
    ignore_changes = [
      recovery_window_in_days,
      force_overwrite_replica_secret,
    ]
  }

  tags = {
    Name     = var.secret_name
    Project  = var.project
    Platform = var.platform
    Country  = var.country
  }
}
