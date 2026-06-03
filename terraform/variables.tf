variable "aws_region" {
  default = "ap-south-2"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "key_name" {
  default = "harshi"
}

variable "ami_id" {
  description = "Amazon Linux 2023 AMI"
}