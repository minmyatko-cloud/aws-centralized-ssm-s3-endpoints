# data "aws_ami" "amazon_linux" {
#   most_recent = true
#   owners      = ["amazon"]

#   filter {
#     name   = "name"
#     values = ["al2023-ami-2023.*-kernel-*-x86_64"]
#   }

#   filter {
#     name   = "architecture"
#     values = ["x86_64"]
#   }

#   filter {
#     name   = "virtualization-type"
#     values = ["hvm"]
#   }

#   filter {
#     name   = "root-device-type"
#     values = ["ebs"]
#   }

#   filter {
#     name   = "state"
#     values = ["available"]
#   }
# }

resource "aws_instance" "private_instance_sg" {
  for_each = var.private_instance_sg

  #ami           = data.aws_ami.amazon_linux.id
  ami           = var.ami_id 
  instance_type = each.value.instance_type

  subnet_id = data.terraform_remote_state.vpc_sg.outputs.private_subnet_ids[
    each.value.vpc_name
  ]

  private_ip = each.value.private_ip

  associate_public_ip_address = false

  vpc_security_group_ids = [
    data.terraform_remote_state.security_group.outputs.spoke_ec2_sg_ids[
      each.value.vpc_name
    ]
  ]

  iam_instance_profile = data.terraform_remote_state.session_manager.outputs.iam_instance_profile_name

  user_data = templatefile("${path.module}/user_data.sh.tpl", {
    aws_region     = var.aws_region
    instance_name  = each.key
    s3_bucket_name = data.terraform_remote_state.storage_s3.outputs.s3_bucket_name
  })

  user_data_replace_on_change = true

  root_block_device {
    volume_size           = each.value.volume_size
    volume_type           = each.value.volume_type
    encrypted             = true
    delete_on_termination = true
  }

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