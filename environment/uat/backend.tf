terraform {
  backend "s3" {
    bucket = "tf-statefile-backend-storage-gaurav"
    key    = "uat/payment/terraform.tfstate"
    region = "us-east-1"
    use_lockfile = true
    
  }
}