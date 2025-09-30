resource "aws_s3_bucket" "this" {
  bucket = var.bucket_name

  tags = {
    Project  = var.project
    Country  = var.country
    Platform = var.platform
    Name     = var.bucket_name
  }
}
