resource "aws_eks_cluster" "my_eks_cluster" {
    name = var.eks_culster_name
    role_arn = aws_iam_role.eks_cluster_role.arn
    version = "1.30"
    #deletion_protection = false
    enabled_cluster_log_types = ["api", "audit", "controllerManager", "scheduler"]
    #billing_mode = "STANDARD"
    vpc_config {
        subnet_ids = values(aws_subnet.public_subnet)[*].id
        security_group_ids = [aws_security_group.Eks_cluster_sg.id]
        endpoint_private_access = true
        endpoint_public_access = true
        public_access_cidrs = ["0.0.0.0/0"]
       
        
    }
    
    kubernetes_network_config {
      ip_family = "ipv4"
    
    }

    
    tags = {
      Name = "my-eks-cluster"
    }

    depends_on = [
        aws_iam_role_policy_attachment.amazon_eks_cluster_policy,
        aws_iam_role_policy_attachment.amazon_eks_vpc_resource_controller
    ]
}   

####################### NODE GROUP #####################################
resource "aws_eks_node_group" "eks_node_group" {
    cluster_name = aws_eks_cluster.my_eks_cluster.name
    node_group_name = "my-eks-node-group"
    node_role_arn = aws_iam_role.node_role.arn
    subnet_ids = values(aws_subnet.public_subnet)[*].id
    scaling_config {
        desired_size = 3
        max_size = 3
        min_size = 1
    }

    instance_types = ["t2.medium"]
    #ami_type = "AL2_x86_64"
    disk_size = 30
    remote_access {
        ec2_ssh_key = var.aws_keypair
        source_security_group_ids = [aws_security_group.eks_node_grp_sg.id]
    }
    tags = {
        Name = "my-eks-node-group"
    }
    depends_on = [
        aws_iam_role_policy_attachment.node_role_attachment_1,
        aws_iam_role_policy_attachment.node_role_attachment_2,
        aws_iam_role_policy_attachment.node_role_attachment_3
    ]
  
}