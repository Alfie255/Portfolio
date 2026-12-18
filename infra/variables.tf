variable "site_name" {
  description = "Name used to tag AWS resources"
  type        = string
  default     = "portfolio"
}

variable "aws_region" {
  description = "AWS region for the S3 bucket"
  type        = string
  default     = "us-east-1"
}

variable "cloudfront_price_class" {
  description = "CloudFront price class. PriceClass_100 is the cheapest and covers North America, Europe and Israel"
  type        = string
  default     = "PriceClass_100"
}

variable "tags" {
  description = "Tags applied to every resource"
  type        = map(string)
  default = {
    Project   = "portfolio"
    ManagedBy = "terraform"
  }
}
