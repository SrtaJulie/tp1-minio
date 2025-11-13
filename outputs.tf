output "bucket_name" {
  description = "Nom du bucket MinIO créé"
  value       = minio_s3_bucket.web_bucket.bucket
}

output "html_object_url" {
  description = "Nom de l'objet HTML stocké"
  value       = minio_s3_object.index_html.object_name
}