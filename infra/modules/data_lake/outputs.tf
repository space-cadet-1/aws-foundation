output "bucket_names" {
  value = { for layer, b in aws_s3_bucket.layer : layer => b.id }
}