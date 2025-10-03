# This block configures Terraform itself, specifying the required providers.
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

# This block configures the AWS provider.
provider "aws" {
  region = "us-east-1"
}

# This resource generates a random, two-word pet name to ensure our S3 bucket has a unique name.
resource "random_pet" "bucket_name_suffix" {
  length = 2
}

# This resource defines the AWS S3 bucket.
# Notice the "acl" line has been removed.
resource "aws_s3_bucket" "my_first_bucket" {
  bucket = "my-first-tf-bucket-${random_pet.bucket_name_suffix.id}"

  tags = {
    Name        = "My First Terraform Bucket"
    ManagedBy   = "Terraform"
    Project     = "Hacktoberfest Contribution"
  }
}

# This new resource explicitly blocks all public access to the bucket.
resource "aws_s3_bucket_public_access_block" "my_first_bucket_access_block" {
  bucket = aws_s3_bucket.my_first_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}


# This output block will display the name of the created S3 bucket.
output "bucket_name" {
  description = "The name of the created S3 bucket."
  value       = aws_s3_bucket.my_first_bucket.bucket
}