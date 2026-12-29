
terraform {
  backend "s3" {
    bucket         = "vehicle-assistance-terraform-state-adarsh-2026"
    key            = "vehicle-assistance/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    dynamodb_table = "vehicle-assistance-terraform-locks"
  }
}
