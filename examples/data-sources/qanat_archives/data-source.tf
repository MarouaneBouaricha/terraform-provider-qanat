data "qanat_archives" "orders" {
  name = "orders"
}

# Restore the newest backup of a deleted database.
resource "qanat_database" "orders_back" {
  name = "orders-back"
  restore = {
    from_archive = data.qanat_archives.orders.archives[0].id
  }
}
