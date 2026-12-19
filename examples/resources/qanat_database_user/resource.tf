resource "qanat_database_user" "reporting" {
  database = qanat_database.orders.name
  name     = "reporting"
  access   = "readonly"

  # Change the value to give the user a new password.
  rotation_trigger = {
    rotated = "2026-12"
  }
}
