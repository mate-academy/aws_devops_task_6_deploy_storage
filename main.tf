# 1. Deploy an S3 storage bucket 
resource "aws_s3_bucket" "s3" {
  bucket = "grafana-bucket-337060810095"
}
# 2. Confugure bucket policy to allow grafana iam role to use storage

resource "aws_s3_bucket_policy" "s3_policy" {
  bucket = aws_s3_bucket.s3.id
  policy = data.aws_iam_policy_document.aim_document.json
}

data "aws_iam_policy_document" "aim_document" {
  statement {
    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::337060810095:role/terraform-20261208182147508000000001"]
    }
    actions = [
      "s3:ListBucket"
    ]
    resources = [
    aws_s3_bucket.s3.arn
    ]
  }

  statement {

    principals {
      type        = "AWS"
      identifiers = ["arn:aws:iam::337060810095:role/terraform-20261208182147508000000001"]
    }

    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]
    resources = [
    "${aws_s3_bucket.s3.arn}/*"
    ]
  }
}
