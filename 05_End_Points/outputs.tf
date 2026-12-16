  # Singapore Endpoint IDs

output "endpoint_sg_ids" {
  description = "Singapore VPC Endpoint IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_sg["ssm"].id
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_sg["ssmmessages"].id
    ec2messages = aws_vpc_endpoint.endpoints_ssm_sg["ec2messages"].id
    s3          = aws_vpc_endpoint.endpoints_s3_sg["s3"].id
  }
}

# Japan Endpoint IDs

output "endpoint_jp_ids" {
  description = "Japan VPC Endpoint IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_jp["ssm"].id
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_jp["ssmmessages"].id
    ec2messages = aws_vpc_endpoint.endpoints_ssm_jp["ec2messages"].id
  }
}

# Korea Endpoint IDs

output "endpoint_kor_ids" {
  description = "Korea VPC Endpoint IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_kor["ssm"].id
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_kor["ssmmessages"].id
    ec2messages = aws_vpc_endpoint.endpoints_ssm_kor["ec2messages"].id
  }
}

# Endpoints DNS Entries

# Singapore Endpoint DNS Entries

output "endpoint_sg_dns_entries" {
  description = "Singapore VPC Endpoint DNS entries"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_sg["ssm"].dns_entry
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_sg["ssmmessages"].dns_entry
    ec2messages = aws_vpc_endpoint.endpoints_ssm_sg["ec2messages"].dns_entry
    s3          = aws_vpc_endpoint.endpoints_s3_sg["s3"].dns_entry
  }
}

# Japan Endpoint DNS Entries

output "endpoint_jp_dns_entries" {
  description = "Japan VPC Endpoint DNS entries"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_jp["ssm"].dns_entry
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_jp["ssmmessages"].dns_entry
    ec2messages = aws_vpc_endpoint.endpoints_ssm_jp["ec2messages"].dns_entry
  }
}

# Korea Endpoint DNS Entries

output "endpoint_kor_dns_entries" {
  description = "Korea VPC Endpoint DNS entries"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_kor["ssm"].dns_entry
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_kor["ssmmessages"].dns_entry
    ec2messages = aws_vpc_endpoint.endpoints_ssm_kor["ec2messages"].dns_entry
  }
}

# Endpoints Network Interface IDs

# Singapore Endpoint ENI IDs

output "endpoint_sg_eni_ids" {
  description = "Singapore VPC Endpoint network interface IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_sg["ssm"].network_interface_ids
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_sg["ssmmessages"].network_interface_ids
    ec2messages = aws_vpc_endpoint.endpoints_ssm_sg["ec2messages"].network_interface_ids
    s3          = aws_vpc_endpoint.endpoints_s3_sg["s3"].network_interface_ids
  }
}

# Japan Endpoint ENI IDs

output "endpoint_jp_eni_ids" {
  description = "Japan VPC Endpoint network interface IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_jp["ssm"].network_interface_ids
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_jp["ssmmessages"].network_interface_ids
    ec2messages = aws_vpc_endpoint.endpoints_ssm_jp["ec2messages"].network_interface_ids
  }
}

# Korea Endpoint ENI IDs

output "endpoint_kor_eni_ids" {
  description = "Korea VPC Endpoint network interface IDs"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_kor["ssm"].network_interface_ids
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_kor["ssmmessages"].network_interface_ids
    ec2messages = aws_vpc_endpoint.endpoints_ssm_kor["ec2messages"].network_interface_ids
  }
}

# Endpoints Status

# Singapore Endpoint Status

output "endpoint_sg_status" {
  description = "Singapore VPC Endpoint status"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_sg["ssm"].state
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_sg["ssmmessages"].state
    ec2messages = aws_vpc_endpoint.endpoints_ssm_sg["ec2messages"].state
    s3          = aws_vpc_endpoint.endpoints_s3_sg["s3"].state
  }
}

# Japan Endpoint Status

output "endpoint_jp_status" {
  description = "Japan VPC Endpoint status"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_jp["ssm"].state
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_jp["ssmmessages"].state
    ec2messages = aws_vpc_endpoint.endpoints_ssm_jp["ec2messages"].state
  }
}

# Korea Endpoint Status

output "endpoint_kor_status" {
  description = "Korea VPC Endpoint status"

  value = {
    ssm         = aws_vpc_endpoint.endpoints_ssm_kor["ssm"].state
    ssmmessages = aws_vpc_endpoint.endpoints_ssm_kor["ssmmessages"].state
    ec2messages = aws_vpc_endpoint.endpoints_ssm_kor["ec2messages"].state
  }
}