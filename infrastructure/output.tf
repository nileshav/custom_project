# VPC ID
output "aws_vpc_id" {
  value       = aws_vpc.concourse_vpc.id
  description = "AWS VPC ID"
}

# Internet Gateway
output "igw_id" {
  value       = aws_internet_gateway.igw_concourse.id
  description = "Internet Gateway ID"
}

output "public_subnet_id" {
  value       = aws_subnet.concourse_pub_sub.id
  description = "Concourse public subnet ID"
}

output "private_subnet_id" {
  value       = aws_subnet.concourse_pri_sub.id
  description = "Concourse private subnet ID"
}

# exposing nat gateway ID
output "nat_gateway_id" {
  value       = aws_nat_gateway.concourse_ngw.id
  description = "Concourse nat gateway ID"
}

# Public Subnet ID
output "Public_Subnet" {
  value       = aws_subnet.concourse_pub_sub.id
  description = "Public subnet ID"
}

# Private Subnet ID
output "Private_Subnet" {
  value       = aws_subnet.concourse_pri_sub.id
  description = "Private subnet ID"
}

# Web Security Group 
output "Web_Security_Group" {
  value       = aws_security_group.web_sg.id
  description = "Web Security Group"
}

# ASG 
output "Auto_Scaling_Group" {
  value = aws_autoscaling_group.web_asg.id
}

# Launch Template
output "Launch_Template" {
  value = aws_launch_template.web_lt.id
}