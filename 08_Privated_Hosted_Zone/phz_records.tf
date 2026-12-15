# Records for Private Hosted Zone (PHZ) for endpoints

resource "aws_route53_record" "phz_records_sg" {
  for_each = var.phz_sg

  zone_id = aws_route53_zone.phz_sg[each.key].zone_id

  name = each.value.domain_name
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints_sg.outputs.endpoint_dns_entries[
      each.key
    ][0].dns_name

    zone_id = data.terraform_remote_state.endpoints_sg.outputs.endpoint_dns_entries[
      each.key
    ][0].hosted_zone_id

    evaluate_target_health = false
  }
}

# Additional record for S3 wildcard to support S3 access from VPCs in the region
resource "aws_route53_record" "s3_wildcard_sg" {

  zone_id = aws_route53_zone.phz_sg["s3"].zone_id

  name = "*.s3.${var.aws_region}.amazonaws.com"
  type = "A"

  alias {
    name = data.terraform_remote_state.endpoints_sg.outputs.endpoint_dns_entries[
      "s3"
    ][0].dns_name

    zone_id = data.terraform_remote_state.endpoints_sg.outputs.endpoint_dns_entries[
      "s3"
    ][0].hosted_zone_id

    evaluate_target_health = false
  }
}