# Attach the AmazonSSMManagedInstanceCore policy to the EC2 SSM role

resource "aws_iam_role_policy_attachment" "ssm_policy_attachment" {
  role = aws_iam_role.ec2_ssm_role.name

  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Attach the custom S3 access policy to the EC2 SSM role
resource "aws_iam_role_policy_attachment" "s3_policy_attachment" {
  role = aws_iam_role.ec2_ssm_role.name

  policy_arn = aws_iam_policy.ec2_s3_policy.arn
}