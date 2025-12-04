provider "aws" { region = "ap-south-1" }
locals { prefix = "Shreya_Pandey_" }

resource "aws_launch_template" "lt" {
  name_prefix   = "${local.prefix}LT"
  image_id      = "ami-0f5ee92e2d63afc18"
  instance_type = "t2.micro"

  user_data = base64encode("#!/bin/bash
yum install -y nginx
systemctl enable nginx
systemctl start nginx
cat > /usr/share/nginx/html/index.html <<'EOF'
ASG Instance served by ${local.prefix}
EOF
")
}

resource "aws_lb" "alb" {
  name               = "${local.prefix}ALB"
  load_balancer_type = "application"
  subnets            = ["REPLACE_PUBLIC_SUBNET_1", "REPLACE_PUBLIC_SUBNET_2"]
}

resource "aws_lb_target_group" "tg" {
  name     = "${local.prefix}TG"
  port     = 80
  protocol = "HTTP"
  vpc_id   = "REPLACE_VPC_ID"
}

resource "aws_autoscaling_group" "asg" {
  name             = "${local.prefix}ASG"
  max_size         = 2
  min_size         = 1
  desired_capacity = 1
  vpc_zone_identifier = ["REPLACE_PRIVATE_SUBNET_1", "REPLACE_PRIVATE_SUBNET_2"]

  launch_template {
    id = aws_launch_template.lt.id
    version = "$Latest"
  }

  target_group_arns = [aws_lb_target_group.tg.arn]
}
