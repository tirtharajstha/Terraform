
variable "keyname" {
  default     = "devops-trs-key"
  description = "EC2 key pair name"
}

variable "ami_name" {
  default     = "ami-0389f259f4c545f2e"
  description = "AWS EC2 AMI ID"
}

variable "instance_type" {
  default     = "t2.medium"
  description = "EC2 instance type"
}

variable "az" {
  default     = "us-east-1d"
  description = "Default availability zone"
}

variable "sg" {
  default     = "sg-0379c9be517e7f79a"
  description = "EC2 security group ID"
}

variable "ec2_name" {
  default     = "devops-tirtharaj-vm"
  description = "EC2 instance Name tag"
}
