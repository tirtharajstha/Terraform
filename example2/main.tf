resource "aws_instance" "ec2-instance" {
  ami                    = var.ami_name
  instance_type          = "t2.micro"
  availability_zone      = "us-east-1d"
  key_name               = var.key_name
  vpc_security_group_ids = ["sg-0379c9be517e7f79a"]
  tags = {
    Name    = "raween280@gmail.com"
    Project = "devops-tirtharaj"
  }
}
