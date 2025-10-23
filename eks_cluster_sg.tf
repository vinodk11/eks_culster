################## CLUSTER SG ################
resource "aws_security_group" "Eks_cluster_sg" {
  vpc_id = aws_vpc.test-vpc.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "Eks-cluster-sg"
  }
}

################## NODE GRP SG ################
resource "aws_security_group" "eks_node_grp_sg" {
    name = "eks_node_grp_sg"
    description = "allows all traffic"
    vpc_id = aws_vpc.test-vpc.id
    ingress {
        description = "allows all traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        description = "Allow all outbound traffic"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
    Name = "Eks-Node-GRP-sg"
  }
  
}