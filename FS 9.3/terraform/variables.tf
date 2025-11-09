variable "region" { type = string, default = "us-east-1" }
variable "project" { type = string, default = "fullstack-app-prod" }
variable "vpc_cidr" { type = string, default = "10.10.0.0/16" }
variable "public_subnets" { type = list(string), default = ["10.10.1.0/24","10.10.2.0/24"] }
variable "private_subnets" { type = list(string), default = ["10.10.101.0/24","10.10.102.0/24"] }
variable "db_password" { type = string, sensitive = true }
variable "db_username" { type = string, default = "admin" }
variable "tf_state_bucket" { type = string }
variable "tf_state_ddb" { type = string }
variable "allowed_cidr" { type = string, default = "0.0.0.0/0" }
