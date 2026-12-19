data "qanat_database" "orders" {
  name = "orders"
}

output "orders_host" {
  value = data.qanat_database.orders.host
}
