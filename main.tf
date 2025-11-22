resource "aws_vpc" "vpc-01" {
  cidr_block = var.vpc-cidr
  tags = {
    Name = var.vpc-name
  }
}

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc-01.id
  tags = {
    Name = var.igw-name
  }
  
}

resource "aws_internet_gateway_attachment" "igw-attch" { 
 internet_gateway_id = aws_internet_gateway.igw.id
 vpc_id = aws_vpc.vpc-01.id
  
}
