resource "aws_s3_bucket_versioning" "storage_s3" {

  bucket = aws_s3_bucket.storage_s3.id

  versioning_configuration {
    status = var.versioning_status
  }
}