terraform {
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "uat-s2-bucket" {
  source                             = "../../modules"
  bucket_name                        = "uat-payment-bucket-gaurav"
  force_destroy                      = true
  environment                        = "uat"
  noncurrent_version_expiration_days = 45
}

output "app_bucket_arn" {
  value = module.uat-s2-bucket.bucket_arn
}
output "app_bucket_name" {
  value = module.uat-s2-bucket.bucket_name
}
output "app_bucket_versioning_status" {
  value = module.uat-s2-bucket.versioning_status
}
output "app_bucket_lifecycle_rule_id" {
  value = module.uat-s2-bucket.bucket_lifecycle_rule_id
}
output "app_bucket_lifecycle_rule_status" {
  value = module.uat-s2-bucket.bucket_lifecycle_rule_status
}
output "app_bucket_public_access_block_status" {
  value = module.uat-s2-bucket.public_access_block_status
}
output "s3_backend_bucket_name" {
  value = module.uat-s2-bucket.backend_bucket_name
}