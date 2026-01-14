module "rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "6.5.5"

  identifier = "${var.project_name}-db"

  engine         = var.db_engine
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class

  allocated_storage = var.db_allocated_storage

  db_name  = var.db_name
  username = var.db_username

  manage_master_user_password = true

  create_db_option_group    = false
  create_db_parameter_group = false

  multi_az          = true
  storage_encrypted = true

  # 🔥 CRITICAL FIX
  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [aws_security_group.rds_sg.id]

  publicly_accessible = false
  skip_final_snapshot = true

  depends_on = [
    module.vpc,
    aws_db_subnet_group.this
  ]

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }
}
