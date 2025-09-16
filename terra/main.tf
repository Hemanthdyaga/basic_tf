provider "aws" {
  region = "us-east-1" # change region if needed
}





# Launch EC2 instance
resource "aws_instance" "my_ec2" {
  ami           = "ami-0360c520857e3138f" # Example Amazon Linux 2 AMI in us-east-1
  instance_type = "t2.micro"              # free-tier eligible
  key_name      = "abhikeypair"
  
  tags = {
    Name = "MyEC2Instance"
  }
}
