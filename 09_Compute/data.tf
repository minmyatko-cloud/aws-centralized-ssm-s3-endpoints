# Retrieve VPC information

data "terraform_remote_state" "vpc_sg" {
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


# Retrieve S3 bucket information

data "terraform_remote_state" "storage_s3" {
  backend = "local"

  config = {
    path = "${path.module}/../07_Storage_S3/terraform.tfstate"
  }
}