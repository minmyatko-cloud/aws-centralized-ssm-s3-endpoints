variable "owner" {
  description = "Resource owner"
  type        = string
}

# Singapore
variable "aws_region_sg" {
  type = string
}

variable "availability_zone_sg" {
  type = string
}

variable "vpc_sg" {
  description = "Singapore Hub and Spoke VPC configurations"

  type = map(object({
    vpc_cidr    = string
    subnet_cidr = string
  }))
}

# Japan
variable "aws_region_jp" {
  type = string
}

variable "availability_zone_jp" {
  type = string
}

variable "vpc_jp" {
  type = map(object({
    vpc_cidr    = string
    subnet_cidr = string
  }))
}


# Korea
variable "aws_region_kor" {
  type = string
}

variable "availability_zone_kor" {
  type = string
}

variable "vpc_kor" {
  type = map(object({
    vpc_cidr    = string
    subnet_cidr = string
  }))
}