resource "aws_iam_policy" "ec2_s3_policy" {
  name        = var.s3_policy_name
  description = "Allow private EC2 instances to access lab S3 bucket"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid    = "AllowListBucket"
        Effect = "Allow"

        Action = [
          "s3:ListBucket"
        ]

        Resource = "arn:aws:s3:::${var.s3_bucket_name}"
      },
      {
        Sid    = "AllowObjectAccess"
        Effect = "Allow"

        Action = [
          "s3:GetObject",
          "s3:PutObject"
        ]

        Resource = "arn:aws:s3:::${var.s3_bucket_name}/*"
      }
    ]
  })

  tags = {
    Name  = var.s3_policy_name
    Owner = var.owner
  }
}