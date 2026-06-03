resource "aws_internet_gateway" "harshitha_igw" {

  vpc_id = var.vpc_id

  tags = {
    Name = "harshitha-igw"
  }
}