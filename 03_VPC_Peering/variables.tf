variable "aws_region" {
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