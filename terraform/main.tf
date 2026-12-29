
locals {
  environment = terraform.workspace == "default" ? "dev" : terraform.workspace
}

module "networking" {
  source = "./modules/networking"

  project_name = var.project_name
  environment  = local.environment
  vpc_cidr     = var.vpc_cidr
}

module "security" {
  source = "./modules/security"

  project_name   = var.project_name
  environment    = local.environment
  vpc_id         = module.networking.vpc_id
  container_port = 5000
}

module "compute" {
  source = "./modules/compute"

  project_name = var.project_name
  environment  = local.environment
  aws_region   = var.aws_region

  vpc_id             = module.networking.vpc_id
  public_subnet_ids  = module.networking.public_subnet_ids
  private_subnet_ids = module.networking.private_subnet_ids

  alb_security_group_id      = module.security.alb_security_group_id
  frontend_security_group_id = module.security.frontend_security_group_id
  backend_security_group_id  = module.security.backend_security_group_id

  ecs_execution_role_arn = module.security.ecs_execution_role_arn
  ecs_task_role_arn      = module.security.ecs_task_role_arn

  backend_secret_arn = module.security.backend_secret_arn

  frontend_desired_count = var.frontend_desired_count
  backend_desired_count  = var.backend_desired_count

  minimum_task_count = var.minimum_task_count
  maximum_task_count = var.maximum_task_count
  cpu_target_value   = var.cpu_target_value
}

module "monitoring" {
  source = "./modules/monitoring"

  project_name = var.project_name
  environment  = local.environment

  ecs_cluster_name      = module.compute.ecs_cluster_name
  frontend_service_name = module.compute.frontend_service_name
  backend_service_name  = module.compute.backend_service_name

  log_retention_days = var.log_retention_days
  alarm_email        = var.alarm_email
}
