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

variable "endpoints_sg" {
  description = "Singapore VPC Interface Endpoints"

  type = map(object({
    service_name        = string
    endpoint_type       = string
    private_dns_enabled = bool
  }))
}