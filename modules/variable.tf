variable "bucket_name" {
    type = string
    description = "The name of the S3 bucket"
    validation {
        condition     = length(var.bucket_name) > 5
        error_message = "The bucket name must be more than 5 characters long."
    }
  
}

variable "environment" {
    type = string
    description = "The environment for the resources"
    validation {
        condition     = contains(["dev", "uat", "prod"], var.environment)
        error_message = "The environment must be one of 'dev', 'uat', or 'prod'."
    }
}

variable "force_destroy" {
    type        = bool
    description = "Whether to force destroy the bucket when deleting"
    default     = false

}

variable "versioning_status" {
    type        = bool
    description = "Whether to enable versioning for the bucket"
    default     = true
}

variable "noncurrent_version_expiration_days" {
    type        = number
    description = "The number of days after which noncurrent versions will be expired"
    default     = 30
    validation {
        condition     = var.noncurrent_version_expiration_days > 30
        error_message = "The noncurrent version expiration days must be greater than 30."
    }
  
}