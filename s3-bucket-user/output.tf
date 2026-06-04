output "s3_buckets_names" {
  description = "s3 bucket names"
  value       = module.s3_bucket.aws_s3_bucket
}