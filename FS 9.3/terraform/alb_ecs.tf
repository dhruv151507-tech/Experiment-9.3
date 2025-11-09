resource "aws_lb" "app_lb" {
  name = "${var.project}-alb"; internal=false; load_balancer_type="application"; security_groups=[aws_security_group.alb_sg.id];
  subnets = [aws_subnet.public_1.id, aws_subnet.public_2.id]
}

resource "aws_lb_target_group" "app_tg" {
  name = "${var.project}-tg"; port = 3000; protocol = "HTTP"; vpc_id = aws_vpc.main.id; target_type = "ip"
  health_check { path="/health"; matcher="200-399"; interval=30 }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.app_lb.arn; port=80; protocol="HTTP"
  default_action { type="forward"; target_group_arn = aws_lb_target_group.app_tg.arn }
}

# HTTPS listener (placeholder) - requires ACM certificate ARN and domain
# resource "aws_lb_listener" "https" {
#   load_balancer_arn = aws_lb.app_lb.arn
#   port = 443
#   protocol = "HTTPS"
#   ssl_policy = "ELBSecurityPolicy-2016-08"
#   certificate_arn = var.acm_certificate_arn
#   default_action { type = "forward"; target_group_arn = aws_lb_target_group.app_tg.arn }
# }
