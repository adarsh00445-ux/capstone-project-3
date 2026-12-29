variable "project_name" {
  description = "Project name for Terraform state resources"
  type        = string
  default     = "vehicle-assistance"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state"
  type        = string
  default     = "vehicle-assistance-terraform-state-adarsh-2026"
}