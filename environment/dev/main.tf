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


module "local_module" {
  source                             = "../../modules"
  bucket_name                        = "may-may-second-new768239"
  force_destroy                      = true
  environment                        = "dev"
  noncurrent_version_expiration_days = 45

}

module "local_2_module" {
  source                             = "../../modules"
  bucket_name                        = "may-may-third-new768239"
  force_destroy                      = true
  environment                        = "dev"
  noncurrent_version_expiration_days = 45

}

output "app_bucket_arn" {
  value = module.local_module.bucket_arn
}
output "app_bucket_name" {
  value = module.local_module.bucket_name
}
output "app_bucket_versioning_status" {
  value = module.local_module.versioning_status
}
output "app_bucket_lifecycle_rule_id" {
  value = module.local_module.bucket_lifecycle_rule_id
}
output "app_bucket_lifecycle_rule_status" {
  value = module.local_module.bucket_lifecycle_rule_status
}
output "app_bucket_public_access_block_status" {
  value = module.local_module.public_access_block_status
}