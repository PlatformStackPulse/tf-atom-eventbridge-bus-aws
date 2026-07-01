output "enabled" {
  description = "Whether the module is enabled."
  value       = local.enabled
}

output "id" {
  description = "The disambiguated tf-label ID for this module's resources (e.g. \"eg-test-thing\")."
  value       = module.this.id
}
