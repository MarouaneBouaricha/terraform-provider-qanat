data "qanat_sizes" "all" {}

locals {
  default_size = one([for s in data.qanat_sizes.all.sizes : s.name if s.default])
}
