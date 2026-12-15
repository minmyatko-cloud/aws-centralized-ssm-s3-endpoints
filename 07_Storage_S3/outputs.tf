# S3 Bucket Name

output "s3_bucket_name" {
  description = "Name of the private S3 bucket"

  value = aws_s3_bucket.storage_s3.bucket
}


# S3 Bucket ID

output "s3_bucket_id" {
  description = "ID of the private S3 bucket"

  value = aws_s3_bucket.storage_s3.id
}


# S3 Bucket ARN

output "s3_bucket_arn" {
  description = "ARN of the private S3 bucket"

  value = aws_s3_bucket.storage_s3.arn
}


# S3 Bucket Regional Domain Name

output "s3_bucket_regional_domain_name" {
  description = "Regional domain name of the S3 bucket"

  value = aws_s3_bucket.storage_s3.bucket_regional_domain_name
}


# S3 Bucket Versioning Status

output "s3_bucket_versioning_status" {
  description = "Versioning status of the S3 bucket"

  value = aws_s3_bucket_versioning.storage_s3.versioning_configuration[0].status
}