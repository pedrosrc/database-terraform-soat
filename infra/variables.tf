variable "aws_region" {
  default = "us-east-1"
}

variable "db_name" {
  description = "Nome do banco de dados"
  type        = string
  default     = "oficina-soat-db"
}

variable "db_user" {
  description = "Usuário do banco"
  type        = string
  default     = "postgres"
}

variable "db_password" {
  description = "Senha do banco"
  type        = string
  sensitive   = true
}