# VPC module
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  tags     = var.tags
}

# Networking module
module "networking" {
  source = "./modules/networking"

  vpc_id = module.vpc.vpc_id

  availability_zone_count = 2

  tags = var.tags
}

module "security_groups" {
  source = "./modules/security-groups"

  vpc_id           = module.vpc.vpc_id
  ssh_allowed_cidr = var.ssh_allowed_cidr != null ? var.ssh_allowed_cidr : var.my_ip

  tags = {
    Project   = "CampusConnect"
    ManagedBy = "Terraform"
  }
}

module "ec2" {
  source = "./modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type

  public_subnet_id  = module.networking.public_subnet_ids[0]
  private_subnet_id = module.networking.private_subnet_ids[0]

  public_sg_id  = module.security_groups.public_ec2_sg_id
  private_sg_id = module.security_groups.private_ec2_sg_id

  iam_instance_profile = module.iam.instance_profile_name

  key_pair_name      = var.key_pair_name
  public_key_path    = var.public_key_path
  public_key_content = var.public_key_content

  tags = {
    Project   = "CampusConnect"
    ManagedBy = "Terraform"
  }
}

module "iam" {
  source = "./modules/iam"

  tags = {
    Project   = "CampusConnect"
    ManagedBy = "Terraform"
  }
}

module "ssm_endpoints" {
  source = "./modules/ssm-endpoints"

  vpc_id = module.vpc.vpc_id

  # Create endpoint network interfaces in the private subnets
  subnet_ids = module.networking.private_subnet_ids

  endpoint_sg_id = module.security_groups.ssm_endpoint_sg_id

  tags = {
    Project   = "CampusConnect"
    ManagedBy = "Terraform"
  }
}

module "rds" {
  source = "./modules/rds"

  project_name = "CampusConnect"

  vpc_id = module.vpc.vpc_id

  private_subnet_ids = module.networking.private_subnet_ids

  ec2_security_group_id = module.security_groups.public_ec2_sg_id

  database_name   = "campusconnect"
  master_username = "dbadmin"
  master_password = var.master_password

  instance_class = "db.t3.micro"
  engine_version = "8.0"
}
