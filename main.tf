provider "aws" {
  region = var.region
}

module "vpc" {
  source      = "./modules/vpc"
  name        = "acme-${var.environment}"
  cidr_block  = var.vpc_cidr
}

resource "aws_s3_bucket" "artifacts" {
  bucket = "acme-widgets-${var.environment}-artifacts-example"
  tags = {
    Owner       = "acme-platform"
    Environment = var.environment
  }
}

resource "aws_s3_bucket_public_access_block" "artifacts" {
  bucket                  = aws_s3_bucket.artifacts.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_versioning" "artifacts" {
  bucket = aws_s3_bucket.artifacts.id
  versioning_configuration {
    status = "Enabled"
  }
}
