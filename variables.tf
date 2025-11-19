variable "vpc_cidr" {
  description = "cidr range for vpc"
  type = string
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  description = "name of vpc"
  type = string
  default = "MyTestVPC"
}

variable "subnet_cidr" {
    description = "value of subnet cidr for vpc"
    type = string
    default = "10.0.1.0/24"
}

variable "subnet_name" {
    description = "value of subnet name for vpc"
    type = string
    default = "MyTestSubnet"
}

variable "igw_name" {
    description = "Value of Internet Gateway for the vpc"
    type = string
    default = "MyTestIGW"
}

variable "ec2_ami" {
    description = "Value of the AMI for the EC2"
    type = string 
    default = "ami-03978d951b279ec0b"
}

variable "ec2_name" {
    description = "Name of the EC2 instance"
    type = string 
    default = "MyTestEC2"
}