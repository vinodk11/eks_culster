resource "aws_vpc" "test-vpc" {
    cidr_block = var.vpc_cidr_block
    tags = local.common_tags
    enable_dns_hostnames = true
    enable_dns_support = true
    instance_tenancy = "default"
    tags_all = {
        Name = "EKS-vpc"
    }
    
    
    
  
}

resource "aws_subnet" "public_subnet" {
    vpc_id = aws_vpc.test-vpc.id
    for_each = {
        for idx, cidr in var.vpc_public_subnets: 
        idx => {
            cidr =  cidr
            az= var.public_subnet_availability_zone_list[idx]
        }
    }    
    cidr_block = each.value.cidr
    availability_zone = each.value.az
    map_public_ip_on_launch = true
    #private_dns_hostname_type_on_launch = "ip-name"
    tags = {
        Name = "EKS-public-subnet-${each.key}"
    }
    
}

resource "aws_subnet" "private_subnet" {
    vpc_id = aws_vpc.test-vpc.id
    #cidr_block = element(var.vpc_private_subnets, tonumber(for_each))
    #map_public_ip_on_launch = true
    for_each = {
        for index, cidr in var.vpc_private_subnets: 
        index => {
            cidr_block = cidr
            availability_zone = var.private_subnet_availability_zone_list[index]
        }
    }
    private_dns_hostname_type_on_launch = "ip-name"
    tags = {
        Name = "EKS-private-subnet-${each.key}"
    }
    cidr_block = each.value.cidr_block
    availability_zone = each.value.availability_zone
}

resource "aws_route_table" "public-route" {
    vpc_id = aws_vpc.test-vpc.id
    tags = {
        Name = "public-route-test-vpc"
    }
}

resource "aws_route_table_association" "pub-rout-table" {
    for_each = aws_subnet.public_subnet
    subnet_id = each.value.id
    route_table_id = aws_route_table.public-route.id
  
}

resource "aws_route_table" "private-route" {
    vpc_id = aws_vpc.test-vpc.id
    tags = {
        Name = "private-route-test-vpc"
    }
}

resource "aws_route_table_association" "priv-rout-table" {
    for_each = aws_subnet.private_subnet
    subnet_id = each.value.id
    route_table_id = aws_route_table.private-route.id
  
}


resource "aws_internet_gateway" "vpc_IGW" {
    vpc_id = aws_vpc.test-vpc.id
    tags = {
        Name = "EKS-vpc-igw"
    }
    
  
}

resource "aws_route" "VPC_IGW_SUBNET" {
    route_table_id = aws_route_table.public-route.id
    destination_cidr_block = var.destination_cidr_block
    gateway_id = aws_internet_gateway.vpc_IGW.id
    
  
}

resource "aws_eip" "nat-eip" {
    domain = "vpc"
    tags = {
        Name = "EKS-nat-gateway-eip"
    }

  
}

resource "aws_nat_gateway" "vpc_nat_gateway" {
    allocation_id = aws_eip.nat-eip.id
    subnet_id = aws_subnet.public_subnet[0].id
    connectivity_type = "public"
    tags = {
        Name = "EKS-nat-gateway"
    }
  
}

resource "aws_route" "nat-route" {
    route_table_id = aws_route_table.private-route.id
    destination_cidr_block = var.destination_cidr_block
    nat_gateway_id = aws_nat_gateway.vpc_nat_gateway.id
  
}