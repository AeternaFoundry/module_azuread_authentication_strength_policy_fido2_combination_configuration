output "authentication_strength_policy_fido2_combination_configurations_id" {
  description = "Map of id values across all authentication_strength_policy_fido2_combination_configurations, keyed the same as var.authentication_strength_policy_fido2_combination_configurations except keys with no id are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_fido2_combination_configuration.authentication_strength_policy_fido2_combination_configurations : k => v.id if v.id != null && length(v.id) > 0 }
}
output "authentication_strength_policy_fido2_combination_configurations_allowed_aaguids" {
  description = "Map of allowed_aaguids values across all authentication_strength_policy_fido2_combination_configurations, keyed the same as var.authentication_strength_policy_fido2_combination_configurations except keys with no allowed_aaguids are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_fido2_combination_configuration.authentication_strength_policy_fido2_combination_configurations : k => v.allowed_aaguids if v.allowed_aaguids != null && length(v.allowed_aaguids) > 0 }
}
output "authentication_strength_policy_fido2_combination_configurations_authentication_strength_policy_id" {
  description = "Map of authentication_strength_policy_id values across all authentication_strength_policy_fido2_combination_configurations, keyed the same as var.authentication_strength_policy_fido2_combination_configurations except keys with no authentication_strength_policy_id are omitted"
  value       = { for k, v in azuread_authentication_strength_policy_fido2_combination_configuration.authentication_strength_policy_fido2_combination_configurations : k => v.authentication_strength_policy_id if v.authentication_strength_policy_id != null && length(v.authentication_strength_policy_id) > 0 }
}

