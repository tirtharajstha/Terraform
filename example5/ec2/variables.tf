variable "key_name" {
  default     = "devops-trs-key"
  description = "key pair name"
}

variable "ami_name" {
  default = "ami-0389f259f4c545f2e"
}

variable "instance_type" {
  default     = "t2.micro"
  description = "Ec2 instance type"
}

variable "availability_zone" {
  default     = "us-east-1"
  description = "default AZ"
}

variable "security_group" {
  default = "sg-0379c9be517e7f79a"
}

variable "ec2_instance_name" {
  default = "devops-tirtharaj-vm"
}
