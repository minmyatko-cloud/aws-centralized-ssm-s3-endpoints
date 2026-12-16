# Retrieve VPC information

data "terraform_remote_state" "vpcs" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}

# Retrieve VPC Endpoint information

data "terraform_remote_state" "endpoints" {
  backend = "local"

  config = {
    path = "${path.module}/../05_End_Points/terraform.tfstate"
  }
}