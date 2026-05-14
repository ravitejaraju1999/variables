variable "ami_id" {

    type = string
  default = "ami-0220d79f3f480ecf5"

}

variable "instance_type" {
    type = string

    default = "t2.micro"

}

variable "ec2_tags" {
    type = map

    default = {
        Name = "terraform-demo"
        Terraform = "true"
        project = "joindevops"
    }
}

variable "sg_name" {
    type = string
    default = "terraform-all"
    description = "terraform attached security group"
}


variable "cidr"{
    type = list(string)
    default = ["0.0.0.0/0"]
    description = "CIDR block for security group rules"
}

variable "ingress_from_port" {
    type = number
    default = 0
    description = "Starting port for ingress rule"
}

variable "ingress_to_port" {
    type = number
    default = 0
    description = "Ending port for ingress rule"
}

variable "egress_from_port" {
    type = number
    default = 0
    description = "Starting port for egress rule"
}

variable "egress_to_port" {
    type = number
    default = 0
    description = "Ending port for egress rule"
}

variable "protocol" {
    type = string
    default = "-1"
    description = "Protocol for security group rules (-1 for all)"
}