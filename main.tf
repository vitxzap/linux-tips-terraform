variable "aws_region" {
  type = string
  description = "The used aws region."
  default = "sa-east-1"
}
provider "aws" {
  region = var.aws_region
}

