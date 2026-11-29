# 1. Deploy an S3 storage bucket 
# 2. Confugure bucket policy to allow grafana iam role to use storage
resource "aws_s3_bucket" "grafana_backups" {
  bucket_prefix = "grafana-backups-"   # имя бакета должно быть уникальным во всём AWS, префикс добавит случайный суффикс
}

data "aws_iam_policy_document" "grafana_backups" {
  statement {
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [aws_s3_bucket.grafana_backups.arn]

    principals {
      type        = "AWS"
      identifiers = [var.grafana_iam_role_arn]
    }
  }

  statement {
    effect    = "Allow"
    actions   = ["s3:GetObject", "s3:PutObject"]
    resources = ["${aws_s3_bucket.grafana_backups.arn}/*"]

    principals {
      type        = "AWS"
      identifiers = [var.grafana_iam_role_arn]
    }
  }
}

resource "aws_s3_bucket_policy" "grafana_backups" {
  bucket = aws_s3_bucket.grafana_backups.id
  policy = data.aws_iam_policy_document.grafana_backups.json
}