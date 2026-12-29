terraform {
    backend "s3" {
        bucket       = "may-may-cuak8239"
        key          = "dev/terraform.tfstate"
        region       = "us-east-1"
        encrypt      = true
        use_lockfile = true
    }
}