resource "aws_instance" "compute_kor" {
  provider = aws.kor
  for_each = var.compute_kor

  ami           = var.ami_id_kor
  instance_type = each.value.instance_type

  subnet_id = data.terraform_remote_state.vpcs.outputs.private_subnet_ids[each.value.vpc_name]

  private_ip                  = each.value.private_ip
  associate_public_ip_address = false

  vpc_security_group_ids = [
    data.terraform_remote_state.security_group.outputs.spoke_ec2_sg_ids[each.value.vpc_name]
  ]

  iam_instance_profile = data.terraform_remote_state.session_manager.outputs.iam_instance_profile_name

  # Install SSM Agent through centralized S3

  user_data = templatefile("${path.module}/user_data.sh.tftpl", {
    s3_region     = var.aws_region_sg
    aws_region    = var.aws_region_kor
    instance_name = each.key
  })

  user_data_replace_on_change = true

  # Root EBS Volume

  root_block_device {
    volume_size           = each.value.volume_size
    volume_type           = each.value.volume_type
    encrypted             = true
    delete_on_termination = true
  }

  # Enable IMDSv2

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  tags = {
    Name  = "ec2-${each.key}"
    Owner = var.owner
  }
}