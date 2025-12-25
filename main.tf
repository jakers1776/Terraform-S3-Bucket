provider "aws" {
  region = var.aws_region
}

resource "random_id" "suffix" {
  byte_length = 4
}

########################
# S3 Bucket
########################
resource "aws_s3_bucket" "this" {
  bucket        = "${var.bucket_name_prefix}-${random_id.suffix.hex}"
  force_destroy = var.force_destroy
}

########################
# IAM Role
########################
resource "aws_iam_role" "this" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = var.trusted_service
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

########################
# IAM Policy: Full access to *this* bucket
########################
resource "aws_iam_policy" "this" {
  name = "${var.role_name}-s3-full-access"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "FullAccessToBucket"
        Effect = "Allow"
        Action = ["s3:*"]
        Resource = [
          aws_s3_bucket.this.arn,
          "${aws_s3_bucket.this.arn}/*"
        ]
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "this" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.this.arn
}
