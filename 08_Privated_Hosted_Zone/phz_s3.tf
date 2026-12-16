# Centralized Private Hosted Zone for S3 Endpoint in Singapore region

resource "aws_route53_zone" "phz_s3" {
  provider = aws.sg
  for_each = var.phz_s3

  name    = each.value.domain_name
  comment = "Centralized S3 Private Hosted Zone"

  vpc {
    vpc_id     = data.terraform_remote_state.vpcs.outputs.vpc_ids[var.hub_vpc_sg]
    vpc_region = var.aws_region_sg
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name  = "phz-s3-sg"
    Owner = var.owner
  }
}

#Associate all six Spoke VPCs

resource "aws_route53_zone_association" "s3_spoke_vpcs" {
  provider = aws.sg

  for_each = merge(
    var.spoke_vpcs_sg,
    var.spoke_vpcs_jp,
    var.spoke_vpcs_kor
  )

  zone_id = aws_route53_zone.phz_s3["s3"].zone_id

  vpc_id = data.terraform_remote_state.vpcs.outputs.vpc_ids[each.value.vpc_name]

  vpc_region = each.value.vpc_region
}

#Create S3 Apex Alias Record

resource "aws_route53_record" "phz_records_s3" {
  provider = aws.sg
  for_each = var.phz_s3

  zone_id = aws_route53_zone.phz_s3[each.key].zone_id

  name = each.value.domain_name
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints.outputs.endpoint_sg_dns_entries["s3"][0].dns_name

    zone_id = data.terraform_remote_state.endpoints.outputs.endpoint_sg_dns_entries["s3"][0].hosted_zone_id

    evaluate_target_health = false
  }
}

# Create S3 Wildcard Alias Record

resource "aws_route53_record" "s3_wildcard_sg" {
  provider = aws.sg

  zone_id = aws_route53_zone.phz_s3["s3"].zone_id

  name = "*.s3.${var.aws_region_sg}.amazonaws.com"
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints.outputs.endpoint_sg_dns_entries["s3"][0].dns_name

    zone_id = data.terraform_remote_state.endpoints.outputs.endpoint_sg_dns_entries["s3"][0].hosted_zone_id

    evaluate_target_health = false
  }
}