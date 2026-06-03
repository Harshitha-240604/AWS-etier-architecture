resource "aws_lb" "harshitha_alb" {

  name = "harshitha-alb"

  internal = false

  load_balancer_type = "application"

  security_groups = [
    var.alb_sg
  ]

  subnets = [
    var.public_subnet1,
    var.public_subnet2
  ]

  tags = {
    Name = "harshitha-alb"
  }
}

resource "aws_lb_target_group" "harshitha_tg" {

  name = "harshitha-tg"

  port = 80

  protocol = "HTTP"

  vpc_id = var.vpc_id

  health_check {
    path = "/"
  }

  tags = {
    Name = "harshitha-target-group"
  }
}

resource "aws_lb_listener" "harshitha_listener" {

  load_balancer_arn = aws_lb.harshitha_alb.arn

  port = 80

  protocol = "HTTP"

  default_action {

    type = "forward"

    target_group_arn = aws_lb_target_group.harshitha_tg.arn
  }
}