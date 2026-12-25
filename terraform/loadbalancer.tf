resource "aws_lb" "techfest" {
  name               = "techfest-lab14-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.web.id]
  subnets            = aws_subnet.public[*].id

  depends_on = [aws_internet_gateway.igw]

  tags = {
    Name = "TechFest-ALB"
  }
}

resource "aws_lb_target_group" "web" {
  name                 = "techfest-lab14-tg"
  port                 = 80
  protocol             = "HTTP"
  vpc_id               = aws_vpc.techfest.id
  deregistration_delay = 10

  health_check {
    path                = "/"
    interval            = 15
    healthy_threshold   = 2
    unhealthy_threshold = 2
    matcher             = "200"
  }
}

resource "aws_lb_target_group_attachment" "web" {
  count            = var.server_count
  target_group_arn = aws_lb_target_group.web.arn
  target_id        = aws_instance.web[count.index].id
  port             = 80
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.techfest.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.web.arn
  }
}
