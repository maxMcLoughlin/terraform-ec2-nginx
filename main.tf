provider "aws" {
  profile = "default"
  region = "us-west-1"
}

#vpc
resource "aws_vpc" "my_test_vpc" {
    cidr_block = var.vpc_cidr
    tags = {
        Name = var.vpc_name
    }
}

#subnet
resource "aws_subnet" "my_test_subnet" {
    vpc_id = aws_vpc.my_test_vpc.id
    cidr_block = var.subnet_cidr
    tags = {
        Name = var.subnet_cidr
    }
}

#creates a route to the internet
resource "aws_internet_gateway" "my_ig" {
    vpc_id = aws_vpc.my_test_vpc.id
    tags = {
        Name = var.igw_name
    }
}

#create a new route table with igw
resource "aws_route_table" "public_rt" {
    vpc_id = aws_vpc.my_test_vpc.id 
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_ig.id
    }
    tags = {
        Name = var.igw_name
    }
}

#associates route table with subnet
resource "aws_route_table_association" "public_1_rt_assoc" {
    subnet_id = aws_subnet.my_test_subnet.id 
    route_table_id = aws_route_table.public_rt.id
}


#creates new security group open to http traffic
resource "aws_security_group" "app_sg" {
    name = "HTTP"
    vpc_id = aws_vpc.my_test_vpc.id

    ingress {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    egress {
        from_port = 0
        to_port = 0
        protocol = -1
        cidr_blocks = ["0.0.0.0/0"]
    }
}

#creates EC2 instance
resource "aws_instance" "app_instance" {
    ami = var.ec2_ami
    instance_type = "t2.micro"
    subnet_id = aws_subnet.my_test_subnet.id
    vpc_security_group_ids = [aws_security_group.app_sg.id]
    associate_public_ip_address = true
    user_data = <<-EOF
    #!/bin/bash -ex
    sudo yum update -y
    sudo yum install nginx -y
    echo "<h1>welcome to ma website</h1>" > /usr/share/nginx/html/index.html
    sudo systemctl enable nginx
    sudo systemctl start nginx

    EOF

    tags = {
        Name = var.ec2_name
    }
}