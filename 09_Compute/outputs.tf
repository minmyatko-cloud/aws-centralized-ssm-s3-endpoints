# EC2 Instance IDs

output "instance_ids" {
  description = "Private EC2 Instance IDs"

  value = {
    spoke-01-sg = aws_instance.private_instance_sg["spoke-01-sg"].id
    spoke-02-sg = aws_instance.private_instance_sg["spoke-02-sg"].id
  }
}


# EC2 Private IP Addresses

output "instance_private_ips" {
  description = "Private IP addresses of EC2 instances"

  value = {
    spoke-01-sg = aws_instance.private_instance_sg["spoke-01-sg"].private_ip
    spoke-02-sg = aws_instance.private_instance_sg["spoke-02-sg"].private_ip
  }
}


# EC2 Private DNS Names

output "instance_private_dns" {
  description = "Private DNS names of EC2 instances"

  value = {
    spoke-01-sg = aws_instance.private_instance_sg["spoke-01-sg"].private_dns
    spoke-02-sg = aws_instance.private_instance_sg["spoke-02-sg"].private_dns
  }
}


# EC2 Instance State

output "instance_states" {
  description = "EC2 instance states"

  value = {
    spoke-01-sg = aws_instance.private_instance_sg["spoke-01-sg"].instance_state
    spoke-02-sg = aws_instance.private_instance_sg["spoke-02-sg"].instance_state
  }
}


# EC2 Availability Zones

output "instance_availability_zones" {
  description = "Availability Zones of EC2 instances"

  value = {
    spoke-01-sg = aws_instance.private_instance_sg["spoke-01-sg"].availability_zone
    spoke-02-sg = aws_instance.private_instance_sg["spoke-02-sg"].availability_zone
  }
}


# EC2 AMI ID

# output "ami_id" {
#   description = "Custom Packer AMI ID"

#   value = var.ami_id
# }