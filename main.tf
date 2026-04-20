provider "aws" {
region = "ap-south-1"
}

resource "aws_vpc" "main" {
cidr_block = "10.0.0.0/16"
}

resource "aws_subnet" "subnet1" {
vpc_id     = aws_vpc.main.id
cidr_block = "10.0.1.0/24"
}

resource "aws_security_group" "sg" {
name   = "allow_ssh"
vpc_id = aws_vpc.main.id

ingress {
from_port   = 22
to_port     = 22
protocol    = "tcp"
cidr_blocks = ["0.0.0.0/0"]
}
}

resource "aws_instance" "ec2" {
ami           = "ami-0f5ee92e2d63afc18"
instance_type = "t2.micro"
subnet_id     = aws_subnet.subnet1.id
vpc_security_group_ids = [aws_security_group.sg.id]
}
