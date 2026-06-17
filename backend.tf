terraform {
  backend "s3" {
    bucket         = "lokesh-terraform-state"
    key            = "docker/terraform.tfstate"
    region         = "ap-south-1"
    
  }
}