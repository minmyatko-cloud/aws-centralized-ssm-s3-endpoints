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

# Regional AMI IDs

variable "ami_id_sg" {
  type = string
}

variable "ami_id_jp" {
  type = string
}

variable "ami_id_kor" {
  type = string
}

# Singapore Compute

variable "compute_sg" {
  type = map(object({
    vpc_name      = string
    instance_type = string
    private_ip    = string
    volume_size   = number
    volume_type   = string
  }))
}

# Japan Compute

variable "compute_jp" {
  type = map(object({
    vpc_name      = string
    instance_type = string
    private_ip    = string
    volume_size   = number
    volume_type   = string
  }))
}

# Korea Compute

variable "compute_kor" {
  type = map(object({
    vpc_name      = string
    instance_type = string
    private_ip    = string
    volume_size   = number
    volume_type   = string
  }))
}