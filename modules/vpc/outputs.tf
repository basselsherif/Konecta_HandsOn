output "vpc_id" {
  value       = aws_vpc.this.id
}

output "igw_id" {
  value = aws_internet_gateway.this.id
}

output "public1_id" {
  value = aws_subnet.public1.id
}

output "public2_id" {
  value = aws_subnet.public2.id
}

output "private1_id" {
  value = aws_subnet.private1.id
}

output "private2_id" {
  value = aws_subnet.private2.id
}

output "public_route_table_ids" {
  value = [
    aws_route_table.public1.id,
    aws_route_table.public2.id
  ]
}

output "private_route_table_ids" {
  value = [
    aws_route_table.private1.id,
    aws_route_table.private2.id
  ]
}

output "nat_gateway_ids" {
  value = [
    aws_nat_gateway.nat1.id,
    aws_nat_gateway.nat2.id
  ]
}

output "default_security_group_id" {
  value = aws_security_group.default_sg.id
}


output "nacl_id" {
  value       = aws_default_network_acl.default_acl.id
  description = "The ID of the default Network ACL"
}



