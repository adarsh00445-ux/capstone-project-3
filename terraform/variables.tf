
variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "vehicle-assistance"
}

variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "ap-south-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "frontend_desired_count" {
  description = "Initial frontend ECS task count"
  type        = number
  default     = 2
}

variable "backend_desired_count" {
  description = "Initial backend ECS task count"
  type        = number
  default     = 2
}

variable "minimum_task_count" {
  description = "Minimum ECS tasks"
  type        = number
  default     = 2
}

variable "maximum_task_count" {
  description = "Maximum ECS tasks"
  type        = number
  default     = 6
}

variable "cpu_target_value" {
  description = "Target CPU utilization percentage"
  type        = number
  default     = 70
}

variable "log_retention_days" {
  description = "CloudWatch log retention"
  type        = number
  default     = 7
}

variable "alarm_email" {
  description = "Email for CloudWatch alarm notifications"
  type        = string
  default     = ""
}
