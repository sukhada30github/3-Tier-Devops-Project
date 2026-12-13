terraform {
  required_version = ">= 1.9.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Replace <account-id> before terraform init.
  backend "s3" {
    bucket       = "cm-tfstate-<account-id>-ap-south-1"
    key          = "cloud-messenger/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
