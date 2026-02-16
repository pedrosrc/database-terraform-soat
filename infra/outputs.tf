output "db_endpoint" {
  description = "O endpoint para conectar no banco de dados"
  value       = aws_db_instance.default.endpoint
}