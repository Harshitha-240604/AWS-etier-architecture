resource "aws_eip" "harshitha_nat_eip" {

  domain = "vpc"

  tags = {
    Name = "harshitha-nat-eip"
  }
}

resource "aws_nat_gateway" "harshitha_nat_gateway" {

  allocation_id = aws_eip.harshitha_nat_eip.id

  subnet_id = var.public_subnet_id

  tags = {
    Name = "harshitha-nat-gateway"
  }
}