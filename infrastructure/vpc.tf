resource "aws_vpc" "concourse_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "concourse_vpc"
  }
}

resource "aws_internet_gateway" "igw_concourse" {
  vpc_id = aws_vpc.concourse_vpc.id

  tags = {
    Name = "igw_concourse"
  }
}