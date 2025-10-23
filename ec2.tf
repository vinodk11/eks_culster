######################## jenkins-vm ##########################
resource "aws_instance" "jenkins-vm" {
    ami = data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    key_name = var.aws_keypair
    user_data = file("${path.module}/jenkins_install.sh")
    associate_public_ip_address = true
    vpc_security_group_ids = [aws_security_group.jenkins-sg.id]
    root_block_device {
      volume_size = 50
      volume_type = "gp2"
      delete_on_termination = true
    }
    tags = {
        Name = "jenkins-vm"
    }
    subnet_id = aws_subnet.public_subnet[1].id

  
}

######################## sonar_qube-vm ##########################
resource "aws_instance" "sonar_qube-vm" {
    ami = data.aws_ami.ubuntu.id
    instance_type = var.instance_type
    key_name = var.aws_keypair
    user_data = file("${path.module}/sonar_install.sh")
    associate_public_ip_address = true
    vpc_security_group_ids = [ aws_security_group.sonar-qube-sg.id ]
    root_block_device {
      volume_size = 50
      volume_type = "gp2"
      delete_on_termination = true
    }
    tags = {
        Name = "jenkins-vm"
    }
    subnet_id = aws_subnet.public_subnet[1].id

  
}