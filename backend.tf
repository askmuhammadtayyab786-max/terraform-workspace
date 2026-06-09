terraform {
  backend "s3" {
    bucket         = "tayyab-terraform-state-2026"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    use_lockfile = true
    encrypt        = true
  }
}