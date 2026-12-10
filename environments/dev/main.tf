
module "simple_vpc" {
  source = "../../modules/simple-vpc"

  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone

  availability_zone_2   = var.availability_zone_2
  public_subnet_2_cidr  = var.public_subnet_2_cidr
  private_subnet_2_cidr = var.private_subnet_2_cidr

  instance_type = var.instance_type
}
