# 1. Deploy an S3 storage bucket 
resource "aws_s3_bucket" "s3-bucket" {
  bucket = "grafana-bucket"

}
# 2. Confugure bucket policy to allow grafana iam role to use storage 
data "aws_iam_policy_document" "bucket_policy" {
  statement {
    principals {
      identifiers = [var.grafana_iam_role_arn]
      type = "AWS"
    }

    actions = [
      "s3:ListBucket"
    ]

    resources = [aws_s3_bucket.s3-bucket.arn]
  }

  statement {
    principals {
      identifiers = [var.grafana_iam_role_arn]
      type = "AWS"
    }

    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]

    resources = [
      "${aws_s3_bucket.s3-bucket.arn}/*"
    ]
  }
}

resource "aws_s3_bucket_policy" "s3-bucket-policy" {
  bucket = aws_s3_bucket.s3-bucket.id
  policy = data.aws_iam_policy_document.bucket_policy.json
}