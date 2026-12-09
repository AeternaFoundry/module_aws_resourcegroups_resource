variable "resourcegroups_resources" {
  description = <<EOT
Map of resourcegroups_resources, attributes below
Required:
    - group_arn
    - resource_arn
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    group_arn    = string
    resource_arn = string
    region       = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

