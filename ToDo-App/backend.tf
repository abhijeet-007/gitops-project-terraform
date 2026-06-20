terraform {
  backend "s3" {
    bucket = "gitops-project-devops"
    key    = "backend/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "gitops-project-devops-lock"
  }
}