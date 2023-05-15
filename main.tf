locals {
  security_group_name = var.enviroment == null ? "opensearch-${var.name}" : "opensearch-${var.enviroment}-${var.name}"
}

resource "aws_security_group" "default" {
  count       = var.vpc_enabled && var.create_security_group ? 1 : 0
  vpc_id      = var.vpc_id
  name        = local.security_group_name
  description = "Allow inbound traffic from Security Groups and CIDRs. Allow all outbound traffic"
  tags        = var.tags

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_security_group_rule" "this" {
  count = var.vpc_enabled && var.create_security_group ? length(var.security_groups) : 0

  description              = "Allow inbound traffic from Security Groups"
  type                     = "ingress"
  from_port                = 0
  to_port                  = 65535
  protocol                 = "tcp"
  source_security_group_id = var.security_groups[count.index]
  security_group_id        = join("", aws_security_group.default.*.id)
}
