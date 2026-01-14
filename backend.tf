terraform {
  backend "s3" {
    bucket  = "prod-eks-terraform-state-101936531064"
    key     = "eks/terraform.tfstate"
    region  = "ap-southeast-1"
    encrypt = true
  }
}
