resource "aws_key_pair" "key-pair" {
  key_name   = "devops-kp-tirtharaj"
  public_key = file("devops-kp-tirtharaj.pub")
}

resource "aws_instance" "ec2-instance" {
  ami                    = var.ami_name
  instance_type          = "t2.micro"
  availability_zone      = "us-east-1d"
  key_name               = aws_key_pair.key-pair.key_name
  vpc_security_group_ids = ["sg-0379c9be517e7f79a"]
  tags = {
    Name    = "raween280@gmail.com"
    Project = "devops-tirtharaj"
  }

  provisioner "file" {
    source      = "deployapp.sh"
    destination = "/tmp/deployapp.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod u+x /tmp/deployapp.sh",
      "sudo /tmp/deployapp.sh"
    ]
  }

  connection {
    user        = var.username
    type        = "ssh"
    private_key = file("devops-kp-tirtharaj")
    host        = self.public_ip

  }
}
