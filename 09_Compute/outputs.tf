# EC2 Instance IDs

output "instance_ids" {
  description = "EC2 Instance IDs across all Regions"

  value = {
    spoke-01-sg = aws_instance.compute_sg["spoke-01-sg"].id
    spoke-02-sg = aws_instance.compute_sg["spoke-02-sg"].id

    spoke-01-jp = aws_instance.compute_jp["spoke-01-jp"].id
    spoke-02-jp = aws_instance.compute_jp["spoke-02-jp"].id

    spoke-01-kor = aws_instance.compute_kor["spoke-01-kor"].id
    spoke-02-kor = aws_instance.compute_kor["spoke-02-kor"].id
  }
}

# EC2 Private IP addresses
output "instance_private_ips" {
  description = "EC2 Private IP addresses"

  value = {
    spoke-01-sg = aws_instance.compute_sg["spoke-01-sg"].private_ip
    spoke-02-sg = aws_instance.compute_sg["spoke-02-sg"].private_ip

    spoke-01-jp = aws_instance.compute_jp["spoke-01-jp"].private_ip
    spoke-02-jp = aws_instance.compute_jp["spoke-02-jp"].private_ip

    spoke-01-kor = aws_instance.compute_kor["spoke-01-kor"].private_ip
    spoke-02-kor = aws_instance.compute_kor["spoke-02-kor"].private_ip
  }
}

# EC2 Instance states

output "instance_states" {
  description = "EC2 Instance states"

  value = {
    spoke-01-sg = aws_instance.compute_sg["spoke-01-sg"].instance_state
    spoke-02-sg = aws_instance.compute_sg["spoke-02-sg"].instance_state

    spoke-01-jp = aws_instance.compute_jp["spoke-01-jp"].instance_state
    spoke-02-jp = aws_instance.compute_jp["spoke-02-jp"].instance_state

    spoke-01-kor = aws_instance.compute_kor["spoke-01-kor"].instance_state
    spoke-02-kor = aws_instance.compute_kor["spoke-02-kor"].instance_state
  }
}

#EC2 Availability Zones

output "instance_availability_zones" {
  description = "EC2 Availability Zones"

  value = {
    spoke-01-sg = aws_instance.compute_sg["spoke-01-sg"].availability_zone
    spoke-02-sg = aws_instance.compute_sg["spoke-02-sg"].availability_zone

    spoke-01-jp = aws_instance.compute_jp["spoke-01-jp"].availability_zone
    spoke-02-jp = aws_instance.compute_jp["spoke-02-jp"].availability_zone

    spoke-01-kor = aws_instance.compute_kor["spoke-01-kor"].availability_zone
    spoke-02-kor = aws_instance.compute_kor["spoke-02-kor"].availability_zone
  }
}

#SSM start-session commands

output "ssm_session_commands" {
  description = "Commands to connect to EC2 using SSM"

  value = {
    spoke-01-sg = "aws ssm start-session --target ${aws_instance.compute_sg["spoke-01-sg"].id} --region ${var.aws_region_sg} --profile terraform-cli-admin"

    spoke-02-sg = "aws ssm start-session --target ${aws_instance.compute_sg["spoke-02-sg"].id} --region ${var.aws_region_sg} --profile terraform-cli-admin"

    spoke-01-jp = "aws ssm start-session --target ${aws_instance.compute_jp["spoke-01-jp"].id} --region ${var.aws_region_jp} --profile terraform-cli-admin"

    spoke-02-jp = "aws ssm start-session --target ${aws_instance.compute_jp["spoke-02-jp"].id} --region ${var.aws_region_jp} --profile terraform-cli-admin"

    spoke-01-kor = "aws ssm start-session --target ${aws_instance.compute_kor["spoke-01-kor"].id} --region ${var.aws_region_kor} --profile terraform-cli-admin"

    spoke-02-kor = "aws ssm start-session --target ${aws_instance.compute_kor["spoke-02-kor"].id} --region ${var.aws_region_kor} --profile terraform-cli-admin"
  }
}