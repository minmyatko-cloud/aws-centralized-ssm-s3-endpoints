# endpoint ids 

output "endpoint_ids" {
  description = "VPC Interface Endpoint IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_sg["ssm"].id
    ssmmessages = aws_vpc_endpoint.endpoints_sg["ssmmessages"].id
    ec2messages = aws_vpc_endpoint.endpoints_sg["ec2messages"].id
    s3          = aws_vpc_endpoint.endpoints_sg["s3"].id
  }
}

# endpoint dns entries

output "endpoint_dns_entries" {
  description = "DNS entries of VPC Interface Endpoints"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_sg["ssm"].dns_entry
    ssmmessages = aws_vpc_endpoint.endpoints_sg["ssmmessages"].dns_entry
    ec2messages = aws_vpc_endpoint.endpoints_sg["ec2messages"].dns_entry
    s3          = aws_vpc_endpoint.endpoints_sg["s3"].dns_entry
  }
}