variable "region" {
  description = "Deployment region (fake sandbox value)"
  type        = string
  default     = "us-west-2"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "staging"
}

variable "vpc_cidr" {
  description = "CIDR block for the ACME VPC"
  type        = string
  default     = "10.42.0.0/16"
}
