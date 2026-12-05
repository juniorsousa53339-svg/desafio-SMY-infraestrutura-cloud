resource "aws_db_instance" "postgresql" {
  identifier = "desafio-esmy-homologacao-postgresql"

  engine         = "postgres"
  engine_version = var.rds_engine_version
  instance_class = var.rds_instance_class
  port           = 5432

  db_name  = var.rds_database_name
  username = var.rds_master_username
  password = var.rds_master_password

  allocated_storage     = var.rds_allocated_storage
  max_allocated_storage = var.rds_max_allocated_storage
  storage_type          = "gp3"
  storage_encrypted     = true

  db_subnet_group_name   = module.vpc.database_subnet_group_name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false

  multi_az            = false
  backup_retention_period = var.rds_backup_retention_period
  deletion_protection = false
  skip_final_snapshot = true

  auto_minor_version_upgrade = true
  apply_immediately           = false

  tags = {
    Componente = "rds-postgresql"
  }
}
