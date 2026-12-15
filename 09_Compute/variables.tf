variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "ami_id" {
  description = "Custom Packer AMI ID without SSM Agent"
  type        = string
}

variable "private_instance_sg" {
  description = "Private EC2 instances in Singapore"

  type = map(object({
    vpc_name      = string
    instance_type = string
    private_ip    = string
    volume_size   = number
    volume_type   = string
  }))
}