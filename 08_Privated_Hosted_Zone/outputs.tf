# Private Hosted Zone IDs

output "phz_ids" {
  description = "Private Hosted Zone IDs"

  value = {
    ssm         = aws_route53_zone.phz_sg["ssm"].zone_id
    ssmmessages = aws_route53_zone.phz_sg["ssmmessages"].zone_id
    ec2messages = aws_route53_zone.phz_sg["ec2messages"].zone_id
    s3          = aws_route53_zone.phz_sg["s3"].zone_id
  }
}


# Private Hosted Zone Names

output "phz_names" {
  description = "Private Hosted Zone domain names"

  value = {
    ssm         = aws_route53_zone.phz_sg["ssm"].name
    ssmmessages = aws_route53_zone.phz_sg["ssmmessages"].name
    ec2messages = aws_route53_zone.phz_sg["ec2messages"].name
    s3          = aws_route53_zone.phz_sg["s3"].name
  }
}


# DNS Alias Records

output "phz_record_names" {
  description = "Private DNS Alias record names"

  value = {
    ssm         = aws_route53_record.phz_records_sg["ssm"].fqdn
    ssmmessages = aws_route53_record.phz_records_sg["ssmmessages"].fqdn
    ec2messages = aws_route53_record.phz_records_sg["ec2messages"].fqdn
    s3          = aws_route53_record.phz_records_sg["s3"].fqdn
    s3_wildcard = aws_route53_record.s3_wildcard_sg.fqdn
  }
}