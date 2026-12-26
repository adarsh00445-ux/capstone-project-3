variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the ALB and target groups operate"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for the Application Load Balancer"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "Security group attached to the ALB"
  type        = string
}

variable "ecs_execution_role_arn" {
  description = "IAM execution role ARN for ECS tasks"
  type        = string
}

variable "ecs_task_role_arn" {
  description = "IAM task role ARN for ECS tasks"
  type        = string
}

variable "frontend_container_port" {
  description = "Frontend container port"
  type        = number
  default     = 80
}

variable "backend_container_port" {
  description = "Backend container port"
  type        = number
  default     = 5000
}

variable "frontend_ecr_repository_url" {
  description = "Frontend ECR repository URL"
  type        = string
}

variable "backend_ecr_repository_url" {
  description = "Backend ECR repository URL"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS tasks"
  type        = list(string)
}

variable "frontend_security_group_id" {
  description = "Security group for frontend ECS tasks"
  type        = string
}

variable "backend_security_group_id" {
  description = "Security group for backend ECS tasks"
  type        = string
}