# -----------------------------------------------------------------------------
# Module-Specific Variables
#
# Note: Standard labeling variables (enabled, namespace, tenant, environment,
# stage, name, delimiter, attributes, tags, label_order, etc.) are provided
# by context.tf via the tf-label module.
# -----------------------------------------------------------------------------

variable "bus_name" {
  description = "Name of the EventBridge event bus. Defaults to the tf-label id (module.this.id) when null."
  type        = string
  default     = null
}

variable "event_source_name" {
  description = "Partner event source that the bus is matched to. Only set for partner event buses."
  type        = string
  default     = null
}
