module "vpc" {
  source = "./vpc"
}

module "sg" {
  source = "./security"
  vpc_id = module.vpc.vpc_id
}

module "ec2" {
  source        = "./ec2"
  instance_type = var.instance_type
  ami           = var.ami
  ec2_count     = 3
  subnet_id     = module.vpc.subnet_id
  sg_id         = module.sg.sg_id
}