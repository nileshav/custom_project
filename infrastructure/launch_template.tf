resource "aws_launch_template" "web_lt" {
  name_prefix   = "web_lt_"
  description   = "Launch Template for all web servers"
  image_id      = "ami-0de716d6197524dd9"
  instance_type = "t3.micro"
  key_name      = "kube-demo"

  network_interfaces {
    associate_public_ip_address = true
    security_groups             = [aws_security_group.web_sg.id]
  }

  tag_specifications {
    resource_type = "instance"
    tags = {
      "Name" = "Web_Instances"
    }
  }

}