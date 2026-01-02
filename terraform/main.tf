resource "aws_vpc" "vpc" {
  cidr_block       = "10.10.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "vpc-app"
  }
}

resource "aws_subnet" "public-sub" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.10.1.0/24"
  availability_zone = var.aws_region

  tags = {
    Name = "public-sub"
  }
}
resource "aws_subnet" "private-sub" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.10.2.0/24"
  availability_zone = var.aws_region

  tags = {
    Name = "private-sub"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "dev-igw"
  }
}
resource "aws_route_table" "pri-rt" {
  vpc_id = aws_vpc.example.id

  route {
    cidr_block = "10.10.2.0/24"
    
  }

 

  tags = {
    Name = "private-rt"
  }
}
resource "aws_route_table" "route-tb" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "10.10.1.0/24"
    gateway_id = aws_internet_gateway.gw.id
  }

  

  tags = {
    Name = "pub-rt"
  }
}
resource "aws_route_table_association" "public-rt" {
  subnet_id      = aws_subnet.public-sub.id
  route_table_id = aws_route_table.route-tb.id
}
resource "aws_route_table_association" "igw-rt" {
  gateway_id     = aws_internet_gateway.gw.id
  route_table_id = aws_route_table.route-tb.id
}
resource "aws_route_table_association" "public-rt" {
  subnet_id      = aws_subnet.private-sub.id
  route_table_id = aws_route_table.route-tb.id
}





