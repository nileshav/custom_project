resource "aws_autoscaling_group" "web_asg" {
  name             = "web_asg"
  max_size         = 3
  min_size         = 1
  desired_capacity = 2

  launch_template {
    id      = aws_launch_template.web_lt.id
    version = "$Latest"
  }

  vpc_zone_identifier = [aws_subnet.concourse_pub_sub.id]

  tag {
    key                 = "Name"
    value               = "web_asg_instance"
    propagate_at_launch = true
  }

  depends_on = [aws_launch_template.web_lt]
}