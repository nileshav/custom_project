# create public route table
resource "aws_route_table" "concourse_pub_rt" {
  region = var.region
  vpc_id = aws_vpc.concourse_vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw_concourse.id
  }
  tags = {
    "Name" = "concourse_pub_rt"
  }
}

# Associate route table with subnet
resource "aws_route_table_association" "pub_rt_association" {
  subnet_id      = aws_subnet.concourse_pub_sub.id
  route_table_id = aws_route_table.concourse_pub_rt.id
}