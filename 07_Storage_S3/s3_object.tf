resource "aws_s3_object" "test_file" {
  bucket       = aws_s3_bucket.storage_s3.id
  key          = "test.txt"
  source       = "${path.module}/test.txt"
  source_hash  = filemd5("${path.module}/test.txt")
  content_type = "text/plain"

  tags = {
    Name  = "test-file"
    Owner = var.owner
  }
}