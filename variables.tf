variable "aws_region" {
  type        = string
  description = "AWS region to deploy into."
  default     = "us-east-1"
}

variable "bucket_name_prefix" {
  type        = string
  description = "Prefix for the bucket name. A random suffix will be appended to ensure global uniqueness."
  default     = "example-bucket"
}

variable "force_destroy" {
  type        = bool
  description = "Whether to allow Terraform to delete the bucket even if it contains objects."
  default     = true
}

variable "role_name" {
  type        = string
  description = "Name of the IAM role to create."
  default     = "s3-full-access-role"
}

variable "trusted_service" {
  type        = string
  description = "AWS service principal that can assume this role (e.g., ec2.amazonaws.com, lambda.amazonaws.com, ecs-tasks.amazonaws.com)."
  default     = "ec2.amazonaws.com"
}
