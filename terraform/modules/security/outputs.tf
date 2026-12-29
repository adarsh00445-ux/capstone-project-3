output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.networking.private_subnet_ids
}

output "ecs_cluster_name" {
  description = "ECS cluster name"
  value       = module.compute.ecs_cluster_name
}

output "frontend_ecr_repository_url" {
  description = "Frontend ECR repository URL"
  value       = module.compute.frontend_ecr_repository_url
}

output "backend_ecr_repository_url" {
  description = "Backend ECR repository URL"
  value       = module.compute.backend_ecr_repository_url
}

output "frontend_service_name" {
  description = "Frontend ECS service name"
  value       = module.compute.frontend_service_name
}

output "backend_service_name" {
  description = "Backend ECS service name"
  value       = module.compute.backend_service_name
}

output "github_actions_role_arn" {
  description = "GitHub Actions IAM role ARN"
  value       = module.security.github_actions_role_arn
}