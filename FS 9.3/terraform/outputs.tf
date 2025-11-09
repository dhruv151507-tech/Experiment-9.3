output "alb_dns" { value = aws_lb.app_lb.dns_name }
output "ecr_backend" { value = aws_ecr_repository.backend.repository_url }
output "ecr_frontend" { value = aws_ecr_repository.frontend.repository_url }
output "rds_endpoint" { value = aws_db_instance.main.address }
