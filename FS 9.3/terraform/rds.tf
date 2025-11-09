resource "aws_db_subnet_group" "default" { name = "${var.project}-db-subnet"; subnet_ids = [aws_subnet.private_1.id, aws_subnet.private_2.id] }

resource "aws_db_instance" "main" {
  identifier = "${var.project}-db"
  engine = "postgres"
  instance_class = "db.t3.micro"
  allocated_storage = 20
  name = "appdb"
  username = var.db_username
  password = var.db_password
  skip_final_snapshot = true
  publicly_accessible = false
  vpc_security_group_ids = [aws_security_group.rds_sg.id]
  db_subnet_group_name = aws_db_subnet_group.default.name
}
