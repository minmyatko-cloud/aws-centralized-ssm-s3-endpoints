# vpc peering connection IDs and status in Singapore

output "vpc_peering_sg_ids" {
  description = "Hub and Spoke VPC Peering connection IDs"

  value = {
    hub-to-spoke-01-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-01-sg"].id
    hub-to-spoke-02-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-02-sg"].id
  }
}

output "vpc_peering_sg_status" {
  description = "VPC Peering connection status"

  value = {
    hub-to-spoke-01-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-01-sg"].accept_status
    hub-to-spoke-02-sg = aws_vpc_peering_connection.vpc_peering_sg["hub-to-spoke-02-sg"].accept_status
  }
}
# vpc peering connection IDs and status in Japan
output "vpc_peering_jp_ids" {
  description = "Hub and Spoke VPC Peering connection IDs"

  value = {
    hub-to-spoke-01-jp = aws_vpc_peering_connection.vpc_peering_jp["hub-to-spoke-01-jp"].id
    hub-to-spoke-02-jp = aws_vpc_peering_connection.vpc_peering_jp["hub-to-spoke-02-jp"].id
  }
}

output "vpc_peering_jp_status" {
  description = "VPC Peering connection status"

  value = {
    hub-to-spoke-01-jp = aws_vpc_peering_connection.vpc_peering_jp["hub-to-spoke-01-jp"].accept_status
    hub-to-spoke-02-jp = aws_vpc_peering_connection.vpc_peering_jp["hub-to-spoke-02-jp"].accept_status
  }
}
# vpc peering connection IDs and status in Korea
output "vpc_peering_kor_ids" {
  description = "Hub and Spoke VPC Peering connection IDs"

  value = {
    hub-to-spoke-01-kor = aws_vpc_peering_connection.vpc_peering_kor["hub-to-spoke-01-kor"].id
    hub-to-spoke-02-kor = aws_vpc_peering_connection.vpc_peering_kor["hub-to-spoke-02-kor"].id
  }
}

output "vpc_peering_kor_status" {
  description = "VPC Peering connection status"

  value = {
    hub-to-spoke-01-kor = aws_vpc_peering_connection.vpc_peering_kor["hub-to-spoke-01-kor"].accept_status
    hub-to-spoke-02-kor = aws_vpc_peering_connection.vpc_peering_kor["hub-to-spoke-02-kor"].accept_status
  }
}

# vpc peering connection IDs from singapore hub to japan spokes
output "vpc_peering_sg_jp_ids" {
  description = "Singapore to Japan VPC Peering IDs"

  value = {
    hub-sg-to-spoke-01-jp = aws_vpc_peering_connection.vpc_peering_sg_jp["hub-sg-to-spoke-01-jp"].id
    hub-sg-to-spoke-02-jp = aws_vpc_peering_connection.vpc_peering_sg_jp["hub-sg-to-spoke-02-jp"].id
  }
}
# vpc peering connection IDs from singapore hub to korea spokes
output "vpc_peering_sg_kor_ids" {
  description = "Singapore to Korea VPC Peering IDs"

  value = {
    hub-sg-to-spoke-01-kor = aws_vpc_peering_connection.vpc_peering_sg_kor["hub-sg-to-spoke-01-kor"].id
    hub-sg-to-spoke-02-kor = aws_vpc_peering_connection.vpc_peering_sg_kor["hub-sg-to-spoke-02-kor"].id
  }
}
# vpc peering connection stats from singapore hub to japan spokes
output "vpc_peering_sg_jp_status" {
  description = "Singapore to Japan VPC Peering status"

  value = {
    hub-sg-to-spoke-01-jp = aws_vpc_peering_connection_accepter.vpc_peering_sg_jp["hub-sg-to-spoke-01-jp"].accept_status
    hub-sg-to-spoke-02-jp = aws_vpc_peering_connection_accepter.vpc_peering_sg_jp["hub-sg-to-spoke-02-jp"].accept_status
  }
}
# vpc peering connection status from singapore hub to korea spokes
output "vpc_peering_sg_kor_status" {
  description = "Singapore to Korea VPC Peering status"

  value = {
    hub-sg-to-spoke-01-kor = aws_vpc_peering_connection_accepter.vpc_peering_sg_kor["hub-sg-to-spoke-01-kor"].accept_status
    hub-sg-to-spoke-02-kor = aws_vpc_peering_connection_accepter.vpc_peering_sg_kor["hub-sg-to-spoke-02-kor"].accept_status
  }
}

# VPC Peering Route IDs from hub to spoke in Singapore

output "hub_to_spoke_route_ids" {
  description = "Hub to Spoke route IDs"

  value = {
    hub-to-spoke-01-sg = aws_route.hub_to_spoke_sg["hub-to-spoke-01-sg"].id
    hub-to-spoke-02-sg = aws_route.hub_to_spoke_sg["hub-to-spoke-02-sg"].id
  }
}
# VPC Peering Route IDs from spoke to hub in Singapore
output "spoke_to_hub_route_ids" {
  description = "Spoke to Hub route IDs"

  value = {
    spoke-01-to-hub-sg = aws_route.spoke_to_hub_sg["hub-to-spoke-01-sg"].id
    spoke-02-to-hub-sg = aws_route.spoke_to_hub_sg["hub-to-spoke-02-sg"].id
  }
}

# VPC Peering Route IDs from hub-singapore to spoke-japan

output "hub_sg_to_spoke_jp_route_ids" {
  description = "Singapore Hub to Japan Spokes route IDs"

  value = {
    hub-sg-to-spoke-01-jp = aws_route.hub_sg_to_spoke_jp["hub-sg-to-spoke-01-jp"].id
    hub-sg-to-spoke-02-jp = aws_route.hub_sg_to_spoke_jp["hub-sg-to-spoke-02-jp"].id
  }
}
# VPC Peering Route IDs from spoke-japan to hub-singapore

output "spoke_jp_to_hub_sg_route_ids" {
  description = "Japan Spokes to Singapore Hub route IDs"

  value = {
    spoke-01-jp-to-hub-sg = aws_route.spoke_jp_to_hub_sg["hub-sg-to-spoke-01-jp"].id
    spoke-02-jp-to-hub-sg = aws_route.spoke_jp_to_hub_sg["hub-sg-to-spoke-02-jp"].id
  }
}

# VPC Peering Route IDs from hub-singapore to spoke-korea

output "hub_sg_to_spoke_kor_route_ids" {
  description = "Singapore Hub to Korea Spokes route IDs"

  value = {
    hub-sg-to-spoke-01-kor = aws_route.hub_sg_to_spoke_kor["hub-sg-to-spoke-01-kor"].id
    hub-sg-to-spoke-02-kor = aws_route.hub_sg_to_spoke_kor["hub-sg-to-spoke-02-kor"].id
  }
}

# VPC Peering Route IDs from spoke-korea to hub-singapore

output "spoke_kor_to_hub_sg_route_ids" {
  description = "Korea Spokes to Singapore Hub route IDs"

  value = {
    spoke-01-kor-to-hub-sg = aws_route.spoke_kor_to_hub_sg["hub-sg-to-spoke-01-kor"].id
    spoke-02-kor-to-hub-sg = aws_route.spoke_kor_to_hub_sg["hub-sg-to-spoke-02-kor"].id
  }
}