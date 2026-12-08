terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-2"

}
module "aws_s3_bucket_1" {
  source = "./modules/s3"
  bucket_name = "terra-module-bucket-001"

}

module "aws_s3_bucket_2" {
  source = "./modules/s3"
  bucket_name = "terra-module-bucket-2"
} 




