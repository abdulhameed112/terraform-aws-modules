provider "aws" {
  region = var.region
}

module "vpc" {
  source = "./modules/vpc"
  name   = var.name
  cidr   = var.cidr
}

module "app" {
  source        = "./modules/ec2"
  name          = var.name
  subnet_id     = module.vpc.public_subnet_id
  vpc_id        = module.vpc.vpc_id
  ingress_cidrs = [var.cidr]
}
