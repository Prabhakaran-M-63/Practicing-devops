resource "aws_s3_bucket" "practicing_s3" {
  bucket = var.bucket_name

  tags = {
    Name = "terra-s3-try"
  }
}
