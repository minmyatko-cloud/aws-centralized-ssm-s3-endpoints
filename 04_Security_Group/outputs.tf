# hub ssm security groups id in singapore, japan and korea

output "hub_ssm_sg_ids" {
  description = "Regional Hub SSM endpoint security group IDs"

  value = {
    hub-sg  = aws_security_group.hub_ssm_sg.id
    hub-jp  = aws_security_group.hub_ssm_jp.id
    hub-kor = aws_security_group.hub_ssm_kor.id
  }
}

# centralized s3 security group id in singapore

output "hub_s3_sg_id" {
  description = "Singapore centralized S3 endpoint security group ID"

  value = aws_security_group.hub_s3_sg.id
}

# spoke ec2 security groups id in singapore, japan and korea

output "spoke_ec2_sg_ids" {
  description = "All regional Spoke EC2 security group IDs"

  value = {
    spoke-01-sg  = aws_security_group.spoke_ec2_sg["spoke-01-sg"].id
    spoke-02-sg  = aws_security_group.spoke_ec2_sg["spoke-02-sg"].id

    spoke-01-jp  = aws_security_group.spoke_ec2_jp["spoke-01-jp"].id
    spoke-02-jp  = aws_security_group.spoke_ec2_jp["spoke-02-jp"].id

    spoke-01-kor = aws_security_group.spoke_ec2_kor["spoke-01-kor"].id
    spoke-02-kor = aws_security_group.spoke_ec2_kor["spoke-02-kor"].id
  }
}