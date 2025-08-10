resource "aws_subnet" "concourse_pub_sub" {
  vpc_id                  = aws_vpc.concourse_vpc.id
  cidr_block              = "10.0.1.0/24"
  map_public_ip_on_launch = true
  tags = {
    "Name" = "concourse_pub_sub"
  }
}