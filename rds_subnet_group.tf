resource "aws_db_subnet_group" "this" {
  name       = "${var.project_name}-db-subnet-${module.vpc.vpc_id}"
  subnet_ids = module.vpc.database_subnets

  tags = {
    Name        = "${var.project_name}-db-subnet"
    Environment = var.environment
    Project     = var.project_name
  }
}
