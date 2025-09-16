provider "aws" {
  region = "us-east-1" # change region if needed
}



# Create a security group allowing SSH
resource "aws_security_group" "allow_ssh" {
  name        = "allow-ssh"
  description = "Allow SSH inbound traffic"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # allow SSH from anywhere (not safe for prod!)
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Launch EC2 instance
resource "aws_instance" "my_ec2" {
  ami           = "ami-0360c520857e3138f" # Example Amazon Linux 2 AMI in us-east-1
  instance_type = "t2.micro"              # free-tier eligible
  key_name      = "abhikeypair"
  vpc_security_group_ids = [aws_security_group.allow_ssh.id]

  tags = {
    Name = "MyEC2Instance"
  }
}
