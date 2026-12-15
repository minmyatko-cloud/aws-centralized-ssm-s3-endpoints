variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "owner" {
  description = "Resource owner"
  type        = string
}

variable "force_destroy" {
  description = "Allow deletion of non-empty S3 bucket"
  type        = bool
}

variable "versioning_status" {
  description = "S3 bucket versioning status"
  type        = string
}