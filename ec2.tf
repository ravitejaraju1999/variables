resource "aws_instance" "terraform" {
    ami = var.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.terraform_all.id]

    tags ={
        Name = var.ec2_tags["Name"]
        Terraform = var.ec2_tags["Terraform"]
        project = var.ec2_tags["project"]
    }

}




resource "aws_security_group" "terraform_all" {
  name        = "terraform-all"
  description = "Security group for EC2"

  # Inbound Rule (Ingress)
  ingress {
    description = "Allow SSH" 
    from_port   = var.ingress_from_port
    to_port     = var.ingress_to_port
    protocol    = var.protocol
    cidr_blocks = var.cidr
  }


  # Outbound Rule (Egress)
  egress {
    description = "Allow all outbound traffic"
    from_port   = var.egress_from_port
    to_port     = var.egress_to_port
    protocol    = var.protocol
    cidr_blocks = var.cidr
  }

  tags = {
    Name = "terraform-all"
  }
}

