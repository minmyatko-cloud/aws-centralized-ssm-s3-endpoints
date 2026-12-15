# Create Privated Hosted Zone
resource "aws_route53_zone" "phz_sg" {
  for_each = var.phz_sg

  name    = each.value.domain_name
  comment = "Centralized Private Hosted Zone for ${each.key}"

  vpc {
    vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
      var.hub_vpc_sg
    ]

    vpc_region = var.aws_region
  }

  lifecycle {
    ignore_changes = [vpc]
  }

  tags = {
    Name  = "phz-${each.key}-sg"
    Owner = var.owner
  }
}

# associate spoke-01-sg private hosted zone with spoke-01-sg VPC
resource "aws_route53_zone_association" "spoke_01_sg" {
  for_each = var.phz_sg

  zone_id = aws_route53_zone.phz_sg[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    "spoke-01-sg"
  ]

  vpc_region = var.aws_region
}

# associate spoke-02-sg private hosted zone with spoke-02-sg VPC
resource "aws_route53_zone_association" "spoke_02_sg" {
  for_each = var.phz_sg

  zone_id = aws_route53_zone.phz_sg[each.key].zone_id

  vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
    "spoke-02-sg"
  ]

  vpc_region = var.aws_region
}


# Alternative approach to associate spoke VPCs with private hosted zones using a dynamic block
# locals {
#   phz_associations = {
#     for pair in setproduct(
#       keys(var.phz_sg),
#       var.spoke_vpcs_sg
#     ) :

#     "${pair[0]}-${pair[1]}" => {
#       phz_key = pair[0]
#       vpc_key = pair[1]
#     }
#   }
# }

# resource "aws_route53_zone_association" "spoke_vpcs_sg" {
#   for_each = local.phz_associations

#   zone_id = aws_route53_zone.phz_sg[
#     each.value.phz_key
#   ].zone_id

#   vpc_id = data.terraform_remote_state.vpc_sg.outputs.vpc_ids[
#     each.value.vpc_key
#   ]

#   vpc_region = var.aws_region
# }