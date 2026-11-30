terraform {
  backend "s3" {
    bucket         = "tf-state-432200622562"
    key            = "tf-ec2/terraform.tfstate"
    region         = "eu-west-1"
    dynamodb_table = "tf-locks"
    encrypt        = true
  }
}
