resource "aws_eip" "nat_eip" {
  domain     = "vpc"
  depends_on = [aws_internet_gateway.igw_concourse]

  tags = {
    "Name" = "nat_eip"
  }
}

resource "aws_nat_gateway" "concourse_ngw" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.concourse_pub_sub.id

  tags = {
    "Name" = "concourse_ngw"
  }
}