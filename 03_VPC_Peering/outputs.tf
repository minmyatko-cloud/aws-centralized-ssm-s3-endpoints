output "vpc_peering_ids" {
  description = "Hub and Spoke VPC Peering connection IDs"

  value = {
    hub-to-spoke-01-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-01-sg"].id
    hub-to-spoke-02-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-02-sg"].id
  }
}

output "vpc_peering_status" {
  description = "VPC Peering connection status"

  value = {
    hub-to-spoke-01-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-01-sg"].accept_status
    hub-to-spoke-02-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-02-sg"].accept_status
  }
}

output "hub_to_spoke_route_ids" {
  description = "Hub to Spoke route IDs"

  value = {
    hub-to-spoke-01-sg = aws_route.hub_to_spoke["hub-to-spoke-01-sg"].id
    hub-to-spoke-02-sg = aws_route.hub_to_spoke["hub-to-spoke-02-sg"].id
  }
}

output "spoke_to_hub_route_ids" {
  description = "Spoke to Hub route IDs"

  value = {
    spoke-01-to-hub-sg = aws_route.spoke_to_hub["hub-to-spoke-01-sg"].id
    spoke-02-to-hub-sg = aws_route.spoke_to_hub["hub-to-spoke-02-sg"].id
  }
}