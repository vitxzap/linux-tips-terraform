terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }
  # Configurando backend para guardar state no bucket
  backend "s3" {
    bucket = "zap-tfstate-bucket"
    key = "zap-terraform.tfstate"
    region = var.aws_region
  }
}