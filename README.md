# Terraform provider for Qanat

Manage [Qanat](https://qanatdb.com) PostgreSQL databases with Terraform:
[documentation in the Terraform Registry](https://registry.terraform.io/providers/marouanebouaricha/qanat/latest/docs).

```hcl
terraform {
  required_providers {
    qanat = { source = "marouanebouaricha/qanat" }
  }
}

provider "qanat" {
  tenant = "acme" # the API key comes from QANAT_TOKEN
}

resource "qanat_database" "orders" {
  name       = "orders"
  storage_gb = 20
}
```

This repository holds the provider's releases and documentation; the source is developed with the
rest of Qanat.
