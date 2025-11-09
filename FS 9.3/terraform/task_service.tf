data "aws_iam_policy_document" "ecs_task_assume" {
  statement { effect = "Allow"; principals { type="Service"; identifiers=["ecs-tasks.amazonaws.com"] } actions=["sts:AssumeRole"] }
}

resource "aws_iam_role" "ecs_task_exec" { name = "${var.project}-ecs-exec"; assume_role_policy = data.aws_iam_policy_document.ecs_task_assume.json }

resource "aws_iam_role_policy_attachment" "exec_policy" { role = aws_iam_role.ecs_task_exec.name; policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy" }

resource "aws_task_definition" "backend" {
  family = "${var.project}-backend"; network_mode = "awsvpc"; requires_compatibilities = ["FARGATE"]; cpu = "512"; memory = "1024"; execution_role_arn = aws_iam_role.ecs_task_exec.arn
  container_definitions = jsonencode([{
    name = "backend"; image = "${aws_ecr_repository.backend.repository_url}:latest"; essential = true;
    portMappings=[{containerPort=3000,protocol="tcp"}];
    environment=[{name="DATABASE_HOST",value=aws_db_instance.main.address},{name="DATABASE_USER",value=var.db_username},{name="DATABASE_PASSWORD",value=var.db_password}]
    logConfiguration={ logDriver="awslogs", options={ "awslogs-group"="/ecs/${var.project}", "awslogs-region"=var.region, "awslogs-stream-prefix"="backend" } }
  }])
}

resource "aws_ecs_service" "backend" {
  name = "${var.project}-backend-svc"; cluster = aws_ecs_cluster.main.id; task_definition = aws_task_definition.backend.arn; desired_count = 2; launch_type = "FARGATE"
  network_configuration { subnets = [aws_subnet.private_1.id, aws_subnet.private_2.id]; security_groups = [aws_security_group.ecs_sg.id]; assign_public_ip = false }
  load_balancer { target_group_arn = aws_lb_target_group.app_tg.arn; container_name = "backend"; container_port = 3000 }
  depends_on = [aws_lb_listener.http]
}

resource "aws_appautoscaling_target" "ecs" {
  max_capacity = 6; min_capacity = 2; resource_id = "service/${aws_ecs_cluster.main.name}/${aws_ecs_service.backend.name}"; scalable_dimension = "ecs:service:DesiredCount"; service_namespace = "ecs"
}

resource "aws_appautoscaling_policy" "cpu_policy" {
  name = "${var.project}-cpu-scaling"; policy_type = "TargetTrackingScaling"; resource_id = aws_appautoscaling_target.ecs.resource_id; scalable_dimension = aws_appautoscaling_target.ecs.scalable_dimension; service_namespace = aws_appautoscaling_target.ecs.service_namespace
  target_tracking_scaling_policy_configuration {
    predefined_metric_specification { predefined_metric_type = "ECSServiceAverageCPUUtilization" }
    target_value = 50.0
    scale_in_cooldown = 300
    scale_out_cooldown = 300
  }
}
