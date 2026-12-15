data "terraform_remote_state" "session_manager" {
  backend = "local"

  config = {
    path = "${path.module}/../06_Session_Manager/terraform.tfstate"
  }
}