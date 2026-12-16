variable "stream_analytics_jobs" {
  description = <<EOT
Map of stream_analytics_jobs, attributes below
Required:
    - location
    - name
    - resource_group_name
    - transformation_query
Optional:
    - compatibility_level
    - content_storage_policy
    - data_locale
    - events_late_arrival_max_delay_in_seconds
    - events_out_of_order_max_delay_in_seconds
    - events_out_of_order_policy
    - output_error_policy
    - sku_name
    - stream_analytics_cluster_id
    - streaming_units
    - tags
    - type
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - job_storage_account (block):
        - account_key (optional)
        - account_name (required)
        - authentication_mode (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                                 = string
    name                                     = string
    resource_group_name                      = string
    transformation_query                     = string
    compatibility_level                      = optional(string)
    content_storage_policy                   = optional(string)
    data_locale                              = optional(string)
    events_late_arrival_max_delay_in_seconds = optional(number)
    events_out_of_order_max_delay_in_seconds = optional(number)
    events_out_of_order_policy               = optional(string)
    output_error_policy                      = optional(string)
    sku_name                                 = optional(string)
    stream_analytics_cluster_id              = optional(string)
    streaming_units                          = optional(number)
    tags                                     = optional(map(string))
    type                                     = optional(string)
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    job_storage_account = optional(object({
      account_key         = optional(string)
      account_name        = string
      authentication_mode = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.stream_analytics_cluster_id == null || (length(v.stream_analytics_cluster_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.compatibility_level == null || (contains(["1.0", "1.1", "1.2"], v.compatibility_level))
      )
    ])
    error_message = "must be one of: \"1.0\", \"1.1\", \"1.2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.data_locale == null || (length(v.data_locale) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.events_late_arrival_max_delay_in_seconds == null || (v.events_late_arrival_max_delay_in_seconds >= -1 && v.events_late_arrival_max_delay_in_seconds <= 1814399)
      )
    ])
    error_message = "must be between -1 and 1814399"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.events_out_of_order_max_delay_in_seconds == null || (v.events_out_of_order_max_delay_in_seconds >= 0 && v.events_out_of_order_max_delay_in_seconds <= 599)
      )
    ])
    error_message = "must be between 0 and 599"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.events_out_of_order_policy == null || (contains(["Adjust", "Drop"], v.events_out_of_order_policy))
      )
    ])
    error_message = "must be one of: \"Adjust\", \"Drop\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.type == null || (contains(["Cloud", "Edge"], v.type))
      )
    ])
    error_message = "must be one of: \"Cloud\", \"Edge\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.output_error_policy == null || (contains(["Drop", "Stop"], v.output_error_policy))
      )
    ])
    error_message = "must be one of: \"Drop\", \"Stop\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.streaming_units == null || (v.streaming_units >= 1 && v.streaming_units <= 120)
      )
    ])
    error_message = "must be between 1 and 120"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.content_storage_policy == null || (contains(["JobStorageAccount", "SystemAccount"], v.content_storage_policy))
      )
    ])
    error_message = "must be one of: \"JobStorageAccount\", \"SystemAccount\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.job_storage_account == null || (v.job_storage_account.authentication_mode == null || (contains(["ConnectionString", "Msi"], v.job_storage_account.authentication_mode)))
      )
    ])
    error_message = "must be one of: \"ConnectionString\", \"Msi\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.job_storage_account == null || (length(v.job_storage_account.account_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.job_storage_account == null || (v.job_storage_account.account_key == null || (length(v.job_storage_account.account_key) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        length(v.transformation_query) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.sku_name == null || (contains(["Standard", "StandardV2"], v.sku_name))
      )
    ])
    error_message = "must be one of: \"Standard\", \"StandardV2\""
  }
  validation {
    condition = alltrue([
      for k, v in var.stream_analytics_jobs : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

