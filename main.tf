terraform {
  required_providers {
    minio = {
      source  = "terraform-provider-minio/minio"
      version = ">= 3.11.0"
    }
  }
}

provider "minio" {
  minio_server   = "127.0.0.1:9000"
  minio_user     = "minioadmin"
  minio_password = "minioadmin"
}

resource "minio_s3_bucket" "web_bucket" {
  bucket = "webbucket"
  acl    = "public"
}

resource "minio_s3_object" "index_html" {
  bucket_name  = minio_s3_bucket.web_bucket.bucket
  object_name  = "index.html"
  source       = "${path.module}/index.html"
  content_type = "text/html"
}

resource "minio_s3_object" "style_css" {
  bucket_name  = minio_s3_bucket.web_bucket.bucket
  object_name  = "style.css"
  source       = "${path.module}/style.css"
  content_type = "text/css"
}