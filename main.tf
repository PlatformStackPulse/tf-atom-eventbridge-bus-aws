# -----------------------------------------------------------------------------
# tf-atom-eventbridge-bus-aws
#
# Single-resource atom: one aws_cloudwatch_event_bus, gated by the standard
# `enabled` flag from context.tf.
# -----------------------------------------------------------------------------

resource "aws_cloudwatch_event_bus" "this" {
  count = local.enabled ? 1 : 0

  name              = coalesce(var.bus_name, module.this.id)
  event_source_name = var.event_source_name
  tags              = local.tags
}
