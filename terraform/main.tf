resource "aws_vpc" "vpc" {
  cidr_block       = "10.10.0.0/16"
  instance_tenancy = "default"

  tags = {
    Name = "project_vpc"
  }
}

resource "aws_subnet" "public_sub" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.10.1.0/24"
  availabilit_zone = var.aws_region;

  tags = {
    Name = "public_sb"
  }
}

resource "aws_subnet" "private_sub" {
  vpc_id     = aws_vpc.vpc.id
  cidr_block = "10.10.2.0/24"
  availabilit_zone = var.aws_region

  tags = {
    Name = "private-sub"
  }
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc.id

  tags = {
    Name = "devops-igw"
  }
}

resource "aws_internet_gateway_attachment" "attach_igw" {
  internet_gateway_id = aws_internet_gateway.attach_igw.id
  vpc_id              = aws_vpc.vpc.id
}

resource "aws_route_table" "dev-pub-rt" {
  vpc_id = aws_vpc.vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.dev-pub-rt.id
  }

  tags = {
    Name = "dev-pub-rt"
  }
}

resource "aws_route_table_association" "pub-as" {
  subnet_id      = aws_subnet.public_sub.id
  route_table_id = aws_route_table.dev-pub-rt.id
}
