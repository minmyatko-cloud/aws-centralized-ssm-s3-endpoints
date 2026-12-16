variable "owner" {
  type = string
}

# AWS Regions

variable "aws_region_sg" {
  type = string
}

variable "aws_region_jp" {
  type = string
}

variable "aws_region_kor" {
  type = string
}

# Hub VPCs

variable "hub_vpc_sg" {
  type = string
}

variable "hub_vpc_jp" {
  type = string
}

variable "hub_vpc_kor" {
  type = string
}

# Private Hosted Zones

variable "phz_sg" {
  type = map(object({
    domain_name = string
  }))
}

variable "phz_jp" {
  type = map(object({
    domain_name = string
  }))
}

variable "phz_kor" {
  type = map(object({
    domain_name = string
  }))
}

variable "phz_s3" {
  type = map(object({
    domain_name = string
  }))
}

# Spoke VPCs

variable "spoke_vpcs_sg" {
  type = map(object({
    vpc_name   = string
    vpc_region = string
  }))
}

variable "spoke_vpcs_jp" {
  type = map(object({
    vpc_name   = string
    vpc_region = string
  }))
}

variable "spoke_vpcs_kor" {
  type = map(object({
    vpc_name   = string
    vpc_region = string
  }))
}