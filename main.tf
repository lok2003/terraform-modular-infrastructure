module "vpc" {
  source = "./modules/vpc"

  vpc        = var.vpc
  pub_subnet = var.pub_subnet
  pri_subnet = var.pri_subnet
}

module "sg" {
  source = "./modules/security-group"
  vpc_id = module.vpc.vpc_id
  sg     = var.sg
}

module "ec2" {
  source            = "./modules/ec2"
  subnet_id         = module.vpc.public_subnet_ids[0]
  security_group_id = module.sg.security_group_id
  key_aws           = var.key_aws
  instance_type     = var.instance_type
}