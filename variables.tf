variable "batch_jobs" {
  description = <<EOT
Map of batch_jobs, attributes below
Required:
    - batch_pool_id
    - name
Optional:
    - common_environment_properties
    - display_name
    - priority
    - task_retry_maximum
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    batch_pool_id                 = string
    name                          = string
    common_environment_properties = optional(map(string))
    display_name                  = optional(string)
    priority                      = optional(number)
    task_retry_maximum            = optional(number)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.batch_jobs : (
        can(regex("^[\\w-]{1,64}$", v.name))
      )
    ])
    error_message = "can only contain any combination of alphanumeric characters along with dash (-) and underscore (_). The name must be from 1 through 64 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_jobs : (
        can(regex("^(/[^/]+/[^/]+)+$", v.batch_pool_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_jobs : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_jobs : (
        v.priority == null || (v.priority >= -1000 && v.priority <= 1000)
      )
    ])
    error_message = "must be between -1000 and 1000"
  }
  validation {
    condition = alltrue([
      for k, v in var.batch_jobs : (
        v.task_retry_maximum == null || (v.task_retry_maximum >= -1)
      )
    ])
    error_message = "must be at least -1"
  }
}

