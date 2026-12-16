variable "cosmosdb_sql_triggers" {
  description = <<EOT
Map of cosmosdb_sql_triggers, attributes below
Required:
    - body
    - container_id
    - name
    - operation
    - type
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    body         = string
    container_id = string
    name         = string
    operation    = string
    type         = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_triggers : (
        length(v.name) >= 1 && length(v.name) <= 255
      )
    ])
    error_message = "must be between 1 and 255 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_triggers : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_triggers : (
        length(v.body) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_triggers : (
        contains(["All", "Create", "Delete", "Replace", "Update"], v.operation)
      )
    ])
    error_message = "must be one of: \"All\", \"Create\", \"Delete\", \"Replace\", \"Update\""
  }
  validation {
    condition = alltrue([
      for k, v in var.cosmosdb_sql_triggers : (
        contains(["Post", "Pre"], v.type)
      )
    ])
    error_message = "must be one of: \"Post\", \"Pre\""
  }
}

