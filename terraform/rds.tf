resource "aws_db_subnet_group" "main" {
  name       = "${local.name}-db-subnets"
  subnet_ids = aws_subnet.private[*].id
}

resource "aws_db_instance" "main" {
  identifier     = "${local.name}-db"
  engine         = "postgres"
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class

  allocated_storage = var.db_allocated_storage
  storage_type      = "gp3"
  storage_encrypted = true

  # Restoring from a snapshot: credentials and db name come from the snapshot
  snapshot_identifier = var.db_snapshot_identifier
  db_name             = var.db_snapshot_identifier == null ? var.db_name : null
  username            = var.db_snapshot_identifier == null ? var.db_username : null
  password            = var.db_snapshot_identifier == null ? var.db_password : null

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false
  multi_az               = false

  backup_retention_period   = 1
  deletion_protection       = false #temporary, set to true in production
  skip_final_snapshot       = false
  final_snapshot_identifier = "${local.name}-db-final"

  lifecycle {
    # prevent_destroy = true
    ignore_changes  = [snapshot_identifier]
  }
}