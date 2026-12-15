# Retrieve the VPC information from the remote state of the VPC module

data "terraform_remote_state" "vpc_sg" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}

# Retrieve the security group informaiton from the remote state of the Security Group module

data "terraform_remote_state" "security_group" {
  backend = "local"

  config = {
    path = "${path.module}/../04_Security_Group/terraform.tfstate"
  }
}