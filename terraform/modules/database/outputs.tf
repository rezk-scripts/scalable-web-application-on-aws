output "db_endpoint" {
  description = "RDS endpoint"
  value       = aws_db_instance.postgres.address

}

output "db_port" {
  description = "Port used by PostgreSQL."
  value       = aws_db_instance.postgres.port

}

output "db_identifier" {
  description = "Identifier of the RDS instance."
  value       = aws_db_instance.postgres.identifier

}

output "db_instance_identifier" {
  description = "RDS instance identifier."
  value       = aws_db_instance.postgres.identifier
}