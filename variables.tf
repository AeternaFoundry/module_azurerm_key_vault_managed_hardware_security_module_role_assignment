variable "key_vault_managed_hardware_security_module_role_assignments" {
  description = <<EOT
Map of key_vault_managed_hardware_security_module_role_assignments, attributes below
Required:
    - managed_hsm_id
    - name
    - principal_id
    - role_definition_id
    - scope
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    managed_hsm_id     = string
    name               = string
    principal_id       = string
    role_definition_id = string
    scope              = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_assignments : (
        can(regex("^(/[^/]+/[^/]+)+$", v.managed_hsm_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_assignments : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_assignments : (
        can(regex("^(/|/keys|/keys/.+)$", v.scope))
      )
    ])
    error_message = "scope should be one of `/`, `/keys', `/keys/<key_name>`"
  }
  validation {
    condition = alltrue([
      for k, v in var.key_vault_managed_hardware_security_module_role_assignments : (
        length(v.principal_id) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

