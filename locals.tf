locals {
  security_group_name = var.enviroment == null ? "opensearch-${var.name}" : "opensearch-${var.enviroment}-${var.name}"
  domain_name         = var.enviroment == null ? "${var.name}" : "${var.enviroment}-${var.name}"
}
