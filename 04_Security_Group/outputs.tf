# Hub Endpoint Security Group ID

output "hub_endpoint_sg_id" {
  description = "Security Group ID for Hub interface endpoints"

  value = aws_security_group.hub_endpoint_sg.id
}


# Spoke EC2 Security Group IDs

output "spoke_ec2_sg_ids" {
  description = "Security Group IDs for Spoke EC2 instances"

  value = {
    spoke-01-sg = aws_security_group.spoke_ec2_sg["spoke-01-sg"].id
    spoke-02-sg = aws_security_group.spoke_ec2_sg["spoke-02-sg"].id
  }
}


# Hub Endpoint Ingress Rule IDs

output "hub_endpoint_ingress_rule_ids" {
  description = "Hub endpoint ingress rule IDs"

  value = {
    spoke-01-sg = aws_vpc_security_group_ingress_rule.hub_endpoint_ingress["spoke-01-sg"].id
    spoke-02-sg = aws_vpc_security_group_ingress_rule.hub_endpoint_ingress["spoke-02-sg"].id
  }
}


# Spoke EC2 Egress Rule IDs

output "spoke_ec2_egress_rule_ids" {
  description = "Spoke EC2 egress rule IDs"

  value = {
    spoke-01-sg = aws_vpc_security_group_egress_rule.spoke_ec2_egress["spoke-01-sg"].id
    spoke-02-sg = aws_vpc_security_group_egress_rule.spoke_ec2_egress["spoke-02-sg"].id
  }
}