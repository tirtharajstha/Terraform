module "my_ec2_instance" {
   source = "../ec2"
      key_name = var.keyname
      ami_name = var.ami_name
      instance_type = var.instance_type
      availability_zone = var.az
      security_group = var.sg
      ec2_instance_name = var.ec2_name

    }
