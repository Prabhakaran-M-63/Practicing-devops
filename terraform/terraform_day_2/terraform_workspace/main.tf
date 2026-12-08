terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-2"
}
 resource "aws_instance" "practicing-terra-ec2" {
  ami           = "ami-0be8bc659bf376130"
  instance_type =  "t3.micro"

   tags = {
     Name = "terraform_work_dev"
   }
 }
 


