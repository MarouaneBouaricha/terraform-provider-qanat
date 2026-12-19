terraform {
  required_providers {
    qanat = {
      source = "marouanebouaricha/qanat"
    }
  }
}

# The API key comes from QANAT_TOKEN (qanat apikey create terraform -t acme).
provider "qanat" {
  api_url = "https://api.qanatdb.com"
  tenant  = "acme"
}
