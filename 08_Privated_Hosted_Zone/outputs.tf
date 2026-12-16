# Private Hosted Zone IDs

# Singapore SSM PHZ IDs

output "phz_sg_ids" {
  description = "Singapore SSM Private Hosted Zone IDs"

  value = {
    ssm         = aws_route53_zone.phz_sg["ssm"].zone_id
    ssmmessages = aws_route53_zone.phz_sg["ssmmessages"].zone_id
    ec2messages = aws_route53_zone.phz_sg["ec2messages"].zone_id
  }
}

# Japan SSM PHZ IDs

output "phz_jp_ids" {
  description = "Japan SSM Private Hosted Zone IDs"

  value = {
    ssm         = aws_route53_zone.phz_jp["ssm"].zone_id
    ssmmessages = aws_route53_zone.phz_jp["ssmmessages"].zone_id
    ec2messages = aws_route53_zone.phz_jp["ec2messages"].zone_id
  }
}

# Korea SSM PHZ IDs

output "phz_kor_ids" {
  description = "Korea SSM Private Hosted Zone IDs"

  value = {
    ssm         = aws_route53_zone.phz_kor["ssm"].zone_id
    ssmmessages = aws_route53_zone.phz_kor["ssmmessages"].zone_id
    ec2messages = aws_route53_zone.phz_kor["ec2messages"].zone_id
  }
}

# Centralized S3 PHZ ID

output "phz_s3_id" {
  description = "Centralized S3 Private Hosted Zone ID"

  value = aws_route53_zone.phz_s3["s3"].zone_id
}

# Private Hosted Zone Names

output "phz_sg_names" {
  description = "Singapore SSM Private Hosted Zone names"

  value = {
    ssm         = aws_route53_zone.phz_sg["ssm"].name
    ssmmessages = aws_route53_zone.phz_sg["ssmmessages"].name
    ec2messages = aws_route53_zone.phz_sg["ec2messages"].name
  }
}

output "phz_jp_names" {
  description = "Japan SSM Private Hosted Zone names"

  value = {
    ssm         = aws_route53_zone.phz_jp["ssm"].name
    ssmmessages = aws_route53_zone.phz_jp["ssmmessages"].name
    ec2messages = aws_route53_zone.phz_jp["ec2messages"].name
  }
}

output "phz_kor_names" {
  description = "Korea SSM Private Hosted Zone names"

  value = {
    ssm         = aws_route53_zone.phz_kor["ssm"].name
    ssmmessages = aws_route53_zone.phz_kor["ssmmessages"].name
    ec2messages = aws_route53_zone.phz_kor["ec2messages"].name
  }
}

output "phz_s3_name" {
  description = "Centralized S3 Private Hosted Zone name"

  value = aws_route53_zone.phz_s3["s3"].name
}

# DNS Records Name

output "phz_sg_record_names" {
  description = "Singapore SSM DNS records"

  value = {
    ssm         = aws_route53_record.phz_records_sg["ssm"].fqdn
    ssmmessages = aws_route53_record.phz_records_sg["ssmmessages"].fqdn
    ec2messages = aws_route53_record.phz_records_sg["ec2messages"].fqdn
  }
}

output "phz_jp_record_names" {
  description = "Japan SSM DNS records"

  value = {
    ssm         = aws_route53_record.phz_records_jp["ssm"].fqdn
    ssmmessages = aws_route53_record.phz_records_jp["ssmmessages"].fqdn
    ec2messages = aws_route53_record.phz_records_jp["ec2messages"].fqdn
  }
}

output "phz_kor_record_names" {
  description = "Korea SSM DNS records"

  value = {
    ssm         = aws_route53_record.phz_records_kor["ssm"].fqdn
    ssmmessages = aws_route53_record.phz_records_kor["ssmmessages"].fqdn
    ec2messages = aws_route53_record.phz_records_kor["ec2messages"].fqdn
  }
}

output "phz_s3_record_names" {
  description = "Centralized S3 DNS records"

  value = {
    s3          = aws_route53_record.phz_records_s3["s3"].fqdn
    s3_wildcard = aws_route53_record.s3_wildcard_sg.fqdn
  }
}

# Centralized S3 Association IDs
output "s3_spoke_association_ids" {
  description = "Centralized S3 PHZ association IDs"

  value = {
    spoke-01-sg = aws_route53_zone_association.s3_spoke_vpcs["spoke-01-sg"].id
    spoke-02-sg = aws_route53_zone_association.s3_spoke_vpcs["spoke-02-sg"].id

    spoke-01-jp = aws_route53_zone_association.s3_spoke_vpcs["spoke-01-jp"].id
    spoke-02-jp = aws_route53_zone_association.s3_spoke_vpcs["spoke-02-jp"].id

    spoke-01-kor = aws_route53_zone_association.s3_spoke_vpcs["spoke-01-kor"].id
    spoke-02-kor = aws_route53_zone_association.s3_spoke_vpcs["spoke-02-kor"].id
  }
}