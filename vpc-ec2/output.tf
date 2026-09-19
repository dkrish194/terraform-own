# output "public_ip" {
#   value = aws_instance.jenkins-instances.public_ip
# }


output "vpc_id" {
  description = "vpc id"
  value = aws_vpc.main.id
}

output "AZs" {
  value = data.aws_availability_zones.AZs
}

# # -- priting public subnes
# output "public_subnets_without_start" {
#   value = aws_subnet.public.cidr_block
# }
output "public_subnets_cidr" {
  value = aws_subnet.public[*].cidr_block
}

# output "public_subnets_with_specific_start" {
#   value = aws_subnet.public[0].cidr_block
# }
# output "public_subnets_with_for_expresss" {
#   value = [ for subnet in aws_subnet.public: subnet.cidr_block ]
# }

output "private_subnets_cidrs" {
  description = "private subnets cidr "
  value = [for subnet in aws_subnet.private: subnet.cidr_block ]
  //  each loop you will get complete one subnet,
  // from that subnet you can get individual field
}
output "database_subnets_cidrs" {
  description = "database subnets"
  value = aws_subnet.database[*].cidr_block
}