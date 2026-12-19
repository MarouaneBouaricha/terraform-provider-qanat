# The password ends up in the state: prefer the ephemeral resource (Terraform 1.10+).
data "qanat_connection" "orders" {
  database = qanat_database.orders.id
}
