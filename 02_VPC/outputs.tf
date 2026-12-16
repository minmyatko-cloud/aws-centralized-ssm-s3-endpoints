# # VPC IDs

# output "vpc_ids" {
#   description = "Hub and Spoke VPC IDs"

#   value = {
#     hub-sg      = aws_vpc.vpc_sg["hub-sg"].id
#     spoke-01-sg = aws_vpc.vpc_sg["spoke-01-sg"].id
#     spoke-02-sg = aws_vpc.vpc_sg["spoke-02-sg"].id
#   }
# }


# # VPC CIDRs

# output "vpc_cidrs" {
#   description = "Hub and Spoke VPC CIDRs"

#   value = {
#     hub-sg      = aws_vpc.vpc_sg["hub-sg"].cidr_block
#     spoke-01-sg = aws_vpc.vpc_sg["spoke-01-sg"].cidr_block
#     spoke-02-sg = aws_vpc.vpc_sg["spoke-02-sg"].cidr_block
#   }
# }


# # Private subnet IDs

# output "private_subnet_ids" {
#   description = "Private subnet IDs"

#   value = {
#     hub-sg      = aws_subnet.private["hub-sg"].id
#     spoke-01-sg = aws_subnet.private["spoke-01-sg"].id
#     spoke-02-sg = aws_subnet.private["spoke-02-sg"].id
#   }
# }


# # Private subnet CIDRs

# output "private_subnet_cidrs" {
#   description = "Private subnet CIDRs"

#   value = {
#     hub-sg      = aws_subnet.private["hub-sg"].cidr_block
#     spoke-01-sg = aws_subnet.private["spoke-01-sg"].cidr_block
#     spoke-02-sg = aws_subnet.private["spoke-02-sg"].cidr_block
#   }
# }


# # Private route table IDs

# output "private_route_table_ids" {
#   description = "Private route table IDs"

#   value = {
#     hub-sg      = aws_route_table.private["hub-sg"].id
#     spoke-01-sg = aws_route_table.private["spoke-01-sg"].id
#     spoke-02-sg = aws_route_table.private["spoke-02-sg"].id
#   }
# }


# # AWS Region

# output "aws_region" {
#   description = "AWS deployment region"
#   value       = var.aws_region
# }