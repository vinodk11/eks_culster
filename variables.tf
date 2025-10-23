variable "region" {
  description = "The AWS region to create resources in."
  type        = string
  default     = "us-east-1"
}

variable "eks_culster_name" {
  description = "The name of the EKS cluster."
  type        = string
  default     = "my-eks-cluster"
  
}


# Environment Variable
variable "environment" {
  description = "Environment Variable used as a prefix"
  type = string
  default = "dev"
}

# Business Division
variable "business_divsion" {
  description = "Business Division in the large organization this Infrastructure belongs"
  type = string
  default = "APPLE"
}

################## VPC VARIABLES  #############
variable "vpc-name" {
    description = "vpc name"
    type = string
    default = "test-vpc"
  
}

variable "vpc_cidr_block" {
    description =  "ip range for vpc"
    type = string
    default = "10.0.0.0/16"
    
  
}

variable "vpc_public_subnets" {
    description = "value"
    type = list(string)
    default = ["10.0.1.0/24", "10.0.2.0/24"]
  
}

variable "vpc_private_subnets" {
    description = "value"
    type = list(string)
    default = ["10.0.3.0/24", "10.0.4.0/24", "10.0.5.0/24"]
  
}
variable "destination_cidr_block" {
   description = "cidr block for nat gateway ind internet gateway"
   type = string
   default = "0.0.0.0/0"

}


variable "public_subnet_availability_zone_list" {
    description = "subnet availability_zones "
    type = list(string)
    default = [ "us-east-1a", "us-east-1b", ]
  
}

variable "private_subnet_availability_zone_list" {
    description = "subnet availability_zones "
    type = list(string)
    default = [ "us-east-1c", "us-east-1d", "us-east-1f" ]
  
}

################  ec2 variables  ########################
variable "aws_ami" {
    description = "aim id from sources"
    type = string
    default = "data.aws_ami.ubuntu.id"
  
}

variable "aws_keypair" {
    description = "to login to the server"
    type = string
    default = "terraform"
  
}

variable "instance_type" {
    description = "intance type which will be created"
    type = string
    default = "t2.medium"
}