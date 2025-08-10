resource "aws_subnet" "concourse_pri_sub" {
  vpc_id                  = aws_vpc.concourse_vpc.id
  cidr_block              = "10.0.3.0/24"
  map_public_ip_on_launch = false
  tags = {
    "Name" = "concourse_pri_sub"
  }
}