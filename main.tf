resource "aws_cloudwatch_event_bus" "this" {
  count = module.this.enabled ? 1 : 0

  name = module.this.id
  tags = module.this.tags
}
