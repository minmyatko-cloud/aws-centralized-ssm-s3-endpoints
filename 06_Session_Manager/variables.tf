variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "iam_role_name" {
  description = "IAM Role name for private EC2 instances"
  type        = string
}

variable "iam_instance_profile_name" {
  description = "IAM Instance Profile name"
  type        = string
}

variable "s3_policy_name" {
  description = "Custom S3 access policy name"
  type        = string
}

variable "s3_bucket_name" {
  description = "S3 bucket for SSM Agent and file transfer"
  type        = string
}