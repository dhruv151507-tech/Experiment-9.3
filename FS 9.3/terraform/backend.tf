terraform {
  required_version = ">= 1.2"
  backend "s3" {
    bucket         = var.tf_state_bucket
    key            = "${var.project}/terraform.tfstate"
    region         = var.region
    dynamodb_table = var.tf_state_ddb
    encrypt        = true
  }
}
