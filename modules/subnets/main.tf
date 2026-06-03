resource "aws_subnet" "harshitha_public_subnet1" {

  vpc_id = var.vpc_id

  cidr_block = "10.0.1.0/24"

  availability_zone = "ap-south-2a"

  map_public_ip_on_launch = true

  tags = {
    Name = "harshitha-public-subnet-1"
  }
}

resource "aws_subnet" "harshitha_public_subnet2" {

  vpc_id = var.vpc_id

  cidr_block = "10.0.2.0/24"

  availability_zone = "ap-south-2b"

  map_public_ip_on_launch = true

  tags = {
    Name = "harshitha-public-subnet-2"
  }
}

resource "aws_subnet" "harshitha_private_app_subnet1" {

  vpc_id = var.vpc_id

  cidr_block = "10.0.3.0/24"

  availability_zone = "ap-south-2a"

  tags = {
    Name = "harshitha-private-app-subnet-1"
  }
}

resource "aws_subnet" "harshitha_private_app_subnet2" {

  vpc_id = var.vpc_id

  cidr_block = "10.0.4.0/24"

  availability_zone = "ap-south-2b"

  tags = {
    Name = "harshitha-private-app-subnet-2"
  }
}

resource "aws_subnet" "harshitha_private_db_subnet1" {

  vpc_id = var.vpc_id

  cidr_block = "10.0.5.0/24"

  availability_zone = "ap-south-2a"

  tags = {
    Name = "harshitha-private-db-subnet-1"
  }
}

resource "aws_subnet" "harshitha_private_db_subnet2" {

  vpc_id = var.vpc_id

  cidr_block = "10.0.6.0/24"

  availability_zone = "ap-south-2b"

  tags = {
    Name = "harshitha-private-db-subnet-2"
  }
}