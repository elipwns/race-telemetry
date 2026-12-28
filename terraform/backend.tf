# Terraform state for this folder lives in S3, in the bucket that aws-iam-management declares (state-bucket.tf).
# Every apply keeps the version before it, and S3 holds the lock while one runs.
terraform {
  backend "s3" {
    bucket       = "elipwns-terraform-state"
    key          = "race-telemetry/terraform/terraform.tfstate"
    region       = "us-west-2"
    encrypt      = true
    use_lockfile = true
  }
}
