resource "qanat_database" "orders" {
  name              = "orders"
  size              = "small"
  storage_gb        = 20
  high_availability = true
  pooler            = true
  extensions        = ["pg_trgm", "vector"]
  allowed_cidrs     = ["203.0.113.0/24"]
}

# Point-in-time recovery into a new database.
resource "qanat_database" "orders_yesterday" {
  name = "orders-yesterday"
  restore = {
    from_database = qanat_database.orders.name
    target_time   = "2026-12-18T09:00:00Z"
  }
}
