data "aws_caller_identity" "current" {}

locals {
  layers = toset(["raw", "clean", "curated", "athena-results"])
  account_id = data.aws_caller_identity.current.account_id
}

resource "aws_s3_bucket" "layer" {
    for_each = local.layers
    
    bucket = "${var.project}-${var.environment}-${each.key}-${local.account_id}"

    force_destroy = true
}
resource "aws_s3_bucket_versioning" "layer" {
  for_each = aws_s3_bucket.layer

  bucket = each.value.id
  versioning_configuration {
    status = "Enabled"
  }
}
resource "aws_s3_bucket_public_access_block" "layer" {
    for_each = aws_s3_bucket.layer
    bucket = each.value.id
    block_public_acls = true
    block_public_policy = true
    ignore_public_acls = true
    restrict_public_buckets = true
}
resource "aws_s3_bucket_server_side_encryption_configuration" "layer" {
    for_each = aws_s3_bucket.layer
    bucket = each.value.id
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  
}
resource "aws_s3_bucket_lifecycle_configuration" "raw" {
    bucket = aws_s3_bucket.layer["raw"].id
    rule {
        id = "raw-to-infrequent-access"
        status = "Enabled"
        filter {}
        transition {
          days = 30
          storage_class = "STANDARD_IA"
        }
    }
}
resource "aws_s3_bucket_lifecycle_configuration" "athena-results" {
    bucket = aws_s3_bucket.layer["athena-results"].id
    rule {
      id = "delete-old-query-results"
      status = "Enabled"
      filter {}
      expiration {
        days = 7
      }
    }
  
}