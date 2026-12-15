resource "aws_iam_instance_profile" "ec2_ssm_profile" {
  name = var.iam_instance_profile_name

  role = aws_iam_role.ec2_ssm_role.name

  tags = {
    Name  = var.iam_instance_profile_name
    Owner = var.owner
  }
}