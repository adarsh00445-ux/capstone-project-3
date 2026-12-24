variable "project_name" {
  description = "Name of the project"
  type        = string
  default     = "vehicle-assistance"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"
}

variable "aws_region" {
  description = "AWS region for infrastructure"
  type        = string
  default     = "ap-south-1"
}
