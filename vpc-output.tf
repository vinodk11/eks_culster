output "vpc-id" {
    description = "vpc id"
    value = aws_vpc.test-vpc.id
  
}

output "public-subnet-id" {
    description = "public subnet id"
    value = toset([for subnet in aws_subnet.public_subnet: subnet.id])
  
}


output "private-subnet-id" {
    description = "private subnet id"
    value = toset([for subnet in aws_subnet.private_subnet: subnet.id])
  
}

output "nat_gateway_id" {
    description = "nat gateway id"
    value = aws_nat_gateway.vpc_nat_gateway
  
}

output "internet_gateway" {
    description = "internet gateway id"
    value = aws_internet_gateway.vpc_IGW
  
}

