resource "aws_instance" "ec2-instance" {
  ami                    = var.ami_name
  instance_type          = var.instance_type
  availability_zone      = var.availability_zone
  key_name               = var.key_name
  vpc_security_group_ids = [var.security_group]
  tags = {
    Name = var.ec2_instance_name

  }
}
