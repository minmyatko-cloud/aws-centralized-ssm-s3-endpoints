terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  alias  = "sg"
  region = var.aws_region_sg
}

provider "aws" {
  alias  = "jp"
  region = var.aws_region_jp
}

provider "aws" {
  alias  = "kor"
  region = var.aws_region_kor
}