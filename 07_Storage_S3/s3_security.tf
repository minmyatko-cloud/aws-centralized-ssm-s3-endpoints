resource "aws_s3_bucket_public_access_block" "storage_s3" {

  bucket = aws_s3_bucket.storage_s3.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Object Ownership Controls for S3 Bucket
resource "aws_s3_bucket_ownership_controls" "storage_s3" {

  bucket = aws_s3_bucket.storage_s3.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}