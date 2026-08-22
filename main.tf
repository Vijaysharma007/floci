module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
}

module "ec2" {
  source            = "./modules/ec2"
  subnet_id         = module.vpc.subnet_id
  security_group_id = module.vpc.security_group_id
  instance_name     = "${var.app_name}-${var.environment}"
}

output "instance_id" {
  value = module.ec2.instance_id
}