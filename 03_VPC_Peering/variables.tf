variable "aws_region_sg" {
  description = "AWS deployment region"
  type        = string
}

variable "aws_region_jp" {
  description = "AWS deployment region"
  type        = string
}

variable "aws_region_kor" {
  description = "AWS deployment region"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "vpc_peering_sg" {
  description = "Hub and Spoke VPC peering configurations"

  type = map(object({
    requester_vpc = string
    accepter_vpc  = string
  }))
}

variable "vpc_peering_jp" {
  description = "Hub and Spoke VPC peering configurations"

  type = map(object({
    requester_vpc = string
    accepter_vpc  = string
  }))
}

variable "vpc_peering_kor" {
  description = "Hub and Spoke VPC peering configurations"

  type = map(object({
    requester_vpc = string
    accepter_vpc  = string
  }))
}

variable "vpc_peering_sg_jp" {
  type = map(object({
    requester_vpc = string
    accepter_vpc  = string
  }))
}

variable "vpc_peering_sg_kor" {
  type = map(object({
    requester_vpc = string
    accepter_vpc  = string
  }))
}
