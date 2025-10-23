locals {
  owners = var.business_divsion
  Environment = var.environment
  name = "${var.business_divsion}-${var.environment}"
  common_tags = {
    owners = var.business_divsion
    Environment = var.environment

  }
}
