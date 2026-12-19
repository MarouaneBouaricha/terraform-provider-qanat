resource "qanat_alert_rule" "orders_storage" {
  condition   = "storage_used_percent"
  database    = qanat_database.orders.name
  threshold   = 80
  for_seconds = 600
}
