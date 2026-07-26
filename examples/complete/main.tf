# -----------------------------------------------------------------------------
# Complete example: tf-atom-eventbridge-bus-aws
# -----------------------------------------------------------------------------

provider "aws" {
  region = "eu-west-1"
}

module "eventbridge_bus" {
  source = "../../"

  namespace   = "eg"
  environment = "euw1"
  stage       = "app"
  name        = "orders"

  tags = {
    Team = "platform"
  }
}

output "bus_arn" {
  description = "ARN of the EventBridge event bus."
  value       = module.eventbridge_bus.arn
}
