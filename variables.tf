variable "authentication_strength_policy_fido2_combination_configurations" {
  description = <<EOT
Map of authentication_strength_policy_fido2_combination_configurations, attributes below
Required:
    - allowed_aaguids
    - authentication_strength_policy_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    allowed_aaguids                   = set(string)
    authentication_strength_policy_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.authentication_strength_policy_fido2_combination_configurations : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.authentication_strength_policy_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.authentication_strength_policy_fido2_combination_configurations : (
        alltrue([for x in v.allowed_aaguids : can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", x))])
      )
    ])
    error_message = "must be a valid UUID"
  }
}

