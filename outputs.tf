output "authentication_strength_policy_fido2_combination_configurations_id" {
  description = "Map of id values across all authentication_strength_policy_fido2_combination_configurations, keyed the same as var.authentication_strength_policy_fido2_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_fido2_combination_configuration.authentication_strength_policy_fido2_combination_configurations : k => v.id }
}
output "authentication_strength_policy_fido2_combination_configurations_allowed_aaguids" {
  description = "Map of allowed_aaguids values across all authentication_strength_policy_fido2_combination_configurations, keyed the same as var.authentication_strength_policy_fido2_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_fido2_combination_configuration.authentication_strength_policy_fido2_combination_configurations : k => v.allowed_aaguids }
}
output "authentication_strength_policy_fido2_combination_configurations_authentication_strength_policy_id" {
  description = "Map of authentication_strength_policy_id values across all authentication_strength_policy_fido2_combination_configurations, keyed the same as var.authentication_strength_policy_fido2_combination_configurations"
  value       = { for k, v in azuread_authentication_strength_policy_fido2_combination_configuration.authentication_strength_policy_fido2_combination_configurations : k => v.authentication_strength_policy_id }
}

