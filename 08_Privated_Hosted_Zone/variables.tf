variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "hub_vpc_sg" {
  description = "Hub VPC key"
  type        = string
}

variable "spoke_vpcs_sg" {
  description = "Spoke VPC keys"
  type        = set(string)
}

variable "phz_sg" {
  description = "Private Hosted Zones for AWS services"

  type = map(object({
    domain_name = string
  }))
}