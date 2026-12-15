variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for private subnets"
  type        = string
}

#crate vpc and subnets for singapore hub and spoke architecture

variable "vpc_sg" {
  description = "Singapore Hub and Spoke VPC configurations"

  type = map(object({
    vpc_cidr    = string
    subnet_cidr = string
  }))
}