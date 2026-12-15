resource "aws_iam_role" "ec2_ssm_role" {
  name        = var.iam_role_name
  description = "IAM Role for private EC2 instances"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

  tags = {
    Name  = var.iam_role_name
    Owner = var.owner
  }
}