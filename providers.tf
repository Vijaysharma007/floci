terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Provider pointed directly at local Floci backend
provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test123"
  secret_key                  = "test123"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

# FORCE PATH-STYLE ROUTING FOR S3 IN LOCAL ENVIRONMENTS
  s3_use_path_style           = true

  
  endpoints {
    ec2 = "http://localhost:4566"
    s3  = "http://localhost:4566"
    iam = "http://localhost:4566"
    sts = "http://localhost:4566"
  }
}
