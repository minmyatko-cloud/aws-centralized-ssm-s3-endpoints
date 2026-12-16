# Retrieve VPC and subnet information

data "terraform_remote_state" "vpcs" {
  backend = "local"

  config = {
    path = "${path.module}/../02_VPC/terraform.tfstate"
  }
}

# Retrieve Security Group information

data "terraform_remote_state" "security_group" {
  backend = "local"

  config = {
    path = "${path.module}/../04_Security_Group/terraform.tfstate"
  }
}

# Retrieve IAM Instance Profile information

data "terraform_remote_state" "session_manager" {
  backend = "local"

  config = {
    path = "${path.module}/../06_Session_Manager/terraform.tfstate"
  }
}