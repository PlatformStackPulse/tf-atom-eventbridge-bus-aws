output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The id (name) of the EventBridge event bus."
  value       = try(aws_cloudwatch_event_bus.this[0].id, null)
}

output "arn" {
  description = "The ARN of the EventBridge event bus."
  value       = try(aws_cloudwatch_event_bus.this[0].arn, null)
}

output "name" {
  description = "The name of the EventBridge event bus."
  value       = try(aws_cloudwatch_event_bus.this[0].name, null)
}
