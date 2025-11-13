variable "minio_server" {
  description = "Adresse du serveur MinIO"
  type        = string
  default     = "127.0.0.1:9000"
}

variable "minio_user" {
  description = "Identifiant MinIO"
  type        = string
  default     = "minioadmin"
}

variable "minio_password" {
  description = "Mot de passe MinIO"
  type        = string
  default     = "minioadmin"
}

variable "bucket_name" {
  description = "Nom du bucket"
  type        = string
  default     = "webbucket"
}