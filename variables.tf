# Global
variable "aws_region" {}
variable "project_name" {}
variable "environment" {}

# Networking
variable "vpc_cidr" {}
variable "azs" {
  type = list(string)
}
variable "public_subnets" {
  type = list(string)
}
variable "private_subnets" {
  type = list(string)
}
variable "database_subnets" {
  type = list(string)
}

# EKS
variable "eks_cluster_name" {}
variable "eks_version" {}
variable "node_instance_types" {
  type = list(string)
}
variable "node_min_size" {}
variable "node_max_size" {}
variable "node_desired_size" {}

# RDS
variable "db_engine" {}
variable "db_engine_version" {}
variable "db_instance_class" {}
variable "db_allocated_storage" {}
variable "db_name" {}
variable "db_username" {}

# Secrets (encrypted)
variable "db_password" {
  sensitive = true
}
