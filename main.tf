provider "aws" {
region = "us-east-1"
}


resource "aws_instance" "three" {
  count         = 10
  ami           = "ami-052064a798f08f0d3"
  instance_type = "t2.micro"

  tags = {
    Name = "dev-server"
  }
}
