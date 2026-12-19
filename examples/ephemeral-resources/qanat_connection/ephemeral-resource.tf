# Ids rather than names: an id is known once the database or user exists, so Terraform reads the
# connection after creating them.
ephemeral "qanat_connection" "reporting" {
  database = qanat_database.orders.id
  user     = qanat_database_user.reporting.id
}

# Hand the URI to a write-only attribute of another provider, e.g. a secret store.
resource "aws_secretsmanager_secret_version" "reporting" {
  secret_id                = aws_secretsmanager_secret.reporting.id
  secret_string_wo         = ephemeral.qanat_connection.reporting.uri
  secret_string_wo_version = 1
}
