module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
  tags         = var.tags
}

module "subnets" {
  source       = "./modules/subnets"
  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
  tags         = var.tags
}

module "nat_igw" {
  source         = "./modules/nat_igw"
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.subnets.public_subnets
  tags           = var.tags
}

module "security_groups" {
  source       = "./modules/security_groups"
  vpc_id       = module.vpc.vpc_id
  project_name = var.project_name
  tags         = var.tags
}

module "alb" {
  source             = "./modules/alb"
  vpc_id             = module.vpc.vpc_id
  public_subnets     = module.subnets.public_subnets
  private_subnets    = module.subnets.private_subnets
  security_group_ids = module.security_groups.alb_sg_id
  project_name       = var.project_name
  tags               = var.tags
}

module "ec2" {
  source               = "./modules/ec2"
  public_subnets       = module.subnets.public_subnets
  private_subnets      = module.subnets.private_subnets
  key_name             = var.key_name
  public_key_path      = var.public_key_path
  instance_type        = var.instance_type
  alb_target_arn       = module.alb.internal_target_group_arn
  project_name         = var.project_name
  tags                 = var.tags
}

