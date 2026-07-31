module "network" {

  source = "../../modules/network"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  vpc_cidr = var.vpc_cidr
  subnets  = var.subnets


}

module "security" {

  source = "../../modules/security"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  vpc_id = module.network.vpc_id

  private_app_subnet_ids = module.network.private_app_subnet_ids

}

module "edge" {

  source = "../../modules/edge"

  providers = {
    aws        = aws
    aws.global = aws.global
  }


  project_name = var.project_name
  environment  = var.environment
  alb_dns_name = module.compute.alb_dns_name

}

module "compute" {

  source = "../../modules/compute"

  project_name = var.project_name
  environment  = var.environment

  instance_type    = var.instance_type
  min_size         = var.min_size
  desired_capacity = var.desired_capacity
  max_size         = var.max_size
  root_volume_size = var.root_volume_size

  instance_profile_name = module.security.instance_profile_name
  app_security_group_id = module.security.app_security_group_id
  alb_security_group_id = module.security.alb_security_group_id

  vpc_id                 = module.network.vpc_id
  public_subnet_ids      = module.network.public_subnet_ids
  private_app_subnet_ids = module.network.private_app_subnet_ids


}

module "database" {

  source = "../../modules/database"

  project_name = var.project_name

  environment = var.environment

  aws_region = var.aws_region

  vpc_id = module.network.vpc_id

  private_db_subnet_ids = module.network.private_db_subnet_ids

  database_security_group_id = module.security.db_security_group_id

  instance_class = var.db_instance_class

  allocated_storage = var.db_allocated_storage

  backup_retention_period = var.db_backup_retention_period

  db_username = var.db_username

  db_password = var.db_password

}

module "monitoring" {

  source = "../../modules/monitoring"

  project_name = var.project_name
  environment  = var.environment
  aws_region   = var.aws_region

  autoscaling_group_name   = module.compute.autoscaling_group_name
  load_balancer_arn_suffix = module.compute.load_balancer_arn_suffix
  target_group_arn_suffix  = module.compute.target_group_arn_suffix

  db_instance_identifier = module.database.db_instance_identifier

  cloudfront_distribution_id = module.edge.cloudfront_distribution_id

}
