resource "aws_security_group" "jenkins-sg" {
    name = "ssh-sg"
    description = "allow tarfic to prot 22"
    vpc_id = aws_vpc.test-vpc.id
    ingress {
        description = "allows port 22"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }

    ingress {
        description = "allows port 8080"
        from_port = 8080
        to_port = 8080
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

    egress {
        description = "allows all ports"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "jenkins-sg"
    } 

  
}


resource "aws_security_group" "sonar-qube-sg" {
    name = "sonar-qube-sg"
    vpc_id = aws_vpc.test-vpc.id
    description = "allow tarfic to prot 22"
    ingress {
        description = "allows port 22"
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }
    ingress {
        description = "allows port 9000"
        from_port = 9000
        to_port = 9000
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]

    }

    egress {
        description = "allows all ports"
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
    }

    tags = {
        Name = "Sonar-qube-sg"
    }
   
  
}

