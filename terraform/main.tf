module "vpc" {
  source = "../modules/vpc"

  vpc_cidr = var.vpc_cidr
}

module "subnets" {
  source = "../modules/subnets"

  vpc_id = module.vpc.vpc_id
}

module "igw" {
  source = "../modules/igw"

  vpc_id = module.vpc.vpc_id
}

module "nat" {
  source = "../modules/nat"

  public_subnet_id = module.subnets.public_subnet1_id
}

module "route_tables" {
  source = "../modules/route-tables"

  vpc_id         = module.vpc.vpc_id
  igw_id         = module.igw.igw_id
  nat_gateway_id = module.nat.nat_gateway_id

  public_subnet1 = module.subnets.public_subnet1_id
  public_subnet2 = module.subnets.public_subnet2_id

  private_subnet1 = module.subnets.private_app_subnet1_id
  private_subnet2 = module.subnets.private_app_subnet2_id
}

module "security_group" {
  source = "../modules/security-group"

  vpc_id = module.vpc.vpc_id
}

module "alb" {
  source = "../modules/alb"

  vpc_id = module.vpc.vpc_id

  alb_sg = module.security_group.alb_sg_id

  public_subnet1 = module.subnets.public_subnet1_id
  public_subnet2 = module.subnets.public_subnet2_id
}

module "ec2" {
  source = "../modules/ec2"

  ami_id   = var.ami_id
  key_name = var.key_name

  sg_id = module.security_group.app_sg_id
}

module "autoscaling" {
  source = "../modules/autoscaling"

  launch_template_id = module.ec2.launch_template_id

  private_subnet1 = module.subnets.private_app_subnet1_id
  private_subnet2 = module.subnets.private_app_subnet2_id
}

module "rds" {
  source = "../modules/rds"

  db_subnet1 = module.subnets.private_db_subnet1_id
  db_subnet2 = module.subnets.private_db_subnet2_id

  db_sg = module.security_group.db_sg_id
}