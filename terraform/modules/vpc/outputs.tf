output "vpc_id" {
  value = aws_vpc.main-vpc.id
}

output "private_subnet_ids" {
  value = aws_subnet.private_subnet[*].id
}
output "public_subnets_ids" {
  value = aws_subnet.public_subnet[*].id
}
