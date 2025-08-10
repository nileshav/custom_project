# create private route table
resource "aws_route_table" "concourse_pri_rt" {
  region = var.region
  vpc_id = aws_vpc.concourse_vpc.id
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.concourse_ngw.id
  }

  tags = {
    "Name" = "concourse_pri_rt"
  }
}

# Associate route table with subnet
resource "aws_route_table_association" "pri_rt_association" {
  subnet_id      = aws_subnet.concourse_pri_sub.id
  route_table_id = aws_route_table.concourse_pri_rt.id
}