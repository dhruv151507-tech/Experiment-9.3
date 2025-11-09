resource "aws_ecr_repository" "frontend" { name = "${var.project}-frontend" }
resource "aws_ecr_repository" "backend"  { name = "${var.project}-backend" }
resource "aws_ecs_cluster" "main" { name = "${var.project}-ecs-cluster" }
