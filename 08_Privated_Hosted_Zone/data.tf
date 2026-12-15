# Retrieve VPC information

data "terraform_remote_state" "vpc_sg" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}


# Retrieve Interface Endpoint information

data "terraform_remote_state" "endpoints_sg" {
  backend = "local"

  config = {
    path = "${path.module}/../05_End_Points/terraform.tfstate"
  }
}