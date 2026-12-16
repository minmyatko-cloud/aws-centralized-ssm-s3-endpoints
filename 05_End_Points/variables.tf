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

# Regional SSM endpoints

variable "endpoints_ssm" {
  type = map(object({
    service_name        = string
    endpoint_type       = string
    private_dns_enabled = bool
  }))
}

# Centralized S3 endpoint

variable "endpoints_s3" {
  type = map(object({
    service_name        = string
    endpoint_type       = string
    private_dns_enabled = bool
  }))
}