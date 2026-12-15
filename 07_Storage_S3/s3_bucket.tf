resource "aws_s3_bucket" "storage_s3" {

  bucket = data.terraform_remote_state.session_manager.outputs.s3_bucket_name

  force_destroy = var.force_destroy # default false

  tags = {
    Name  = data.terraform_remote_state.session_manager.outputs.s3_bucket_name
    Owner = var.owner
  }
}