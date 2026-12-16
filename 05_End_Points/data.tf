# VPC remote state

data "terraform_remote_state" "vpc_sg" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}

data "terraform_remote_state" "vpc_jp" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}

data "terraform_remote_state" "vpc_kor" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}

# Security Group remote state

data "terraform_remote_state" "security_group" {
  backend = "local"

  config = {
    path = "${path.module}/../04_Security_Group/terraform.tfstate"
  }
}