output "bucket_id" {
  value = aws_s3_bucket.storage_bucket.id

}
output "bucket_name" {
  value = aws_s3_bucket.storage_bucket.bucket
}
output "versioning_status" {
  value = aws_s3_bucket_versioning.storage_bucket_versioning.versioning_configuration[0].status
}
output "public_access_block_status" {
  value = aws_s3_bucket_public_access_block.storage_bucket_public_access_block.block_public_acls
}
output "bucket_arn" {
  value = aws_s3_bucket.storage_bucket.arn

}

output "bucket_lifecycle_rule_id" {
  value = aws_s3_bucket_lifecycle_configuration.storage_bucket_lifecycle.rule[0].id
}
output "bucket_lifecycle_rule_status" {
  value = aws_s3_bucket_lifecycle_configuration.storage_bucket_lifecycle.rule[0].status
}

output "backend_bucket_name" {
  value = aws_s3_bucket.storage_bucket.bucket
}