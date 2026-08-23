module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
}

module "ec2" {
  source            = "./modules/ec2"
  subnet_id         = module.vpc.subnet_id
  security_group_id = module.vpc.security_group_id
  instance_name     = "${var.app_name}-${var.environment}"
  bucket_name       = module.s3.bucket_name
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = "${var.app_name}-media-${var.environment}"
}
