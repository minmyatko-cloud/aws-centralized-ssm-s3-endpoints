# IAM Role Name

output "iam_role_name" {
  description = "IAM Role name for private EC2 instances"

  value = aws_iam_role.ec2_ssm_role.name
}


# IAM Role ARN

output "iam_role_arn" {
  description = "IAM Role ARN"

  value = aws_iam_role.ec2_ssm_role.arn
}


# Custom S3 Policy ARN

output "s3_policy_arn" {
  description = "Custom S3 access policy ARN"

  value = aws_iam_policy.ec2_s3_policy.arn
}


# IAM Instance Profile Name

output "iam_instance_profile_name" {
  description = "IAM Instance Profile name for EC2 instances"

  value = aws_iam_instance_profile.ec2_ssm_profile.name
}


# IAM Instance Profile ARN

output "iam_instance_profile_arn" {
  description = "IAM Instance Profile ARN"

  value = aws_iam_instance_profile.ec2_ssm_profile.arn
}


# S3 Bucket Name

output "s3_bucket_name" {
  description = "S3 bucket name for centralized endpoint lab"

  value = var.s3_bucket_name
}