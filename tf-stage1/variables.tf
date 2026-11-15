variable "dns_zones" {
  type = list(string)
}

variable "servers" {
  type = list(object({
    provider            = string
    zone                = string
    fqdn                = string
    type                = string
    subscription_period = optional(string, "hourly")
    http3               = optional(bool, false)
  }))

  validation {
    condition = alltrue([
      for server in var.servers :
      contains(["scaleway"], server.provider)
    ])
    error_message = "Provider must be scaleway."
  }

  validation {
    condition = alltrue([
      for server in var.servers :
      contains(var.dns_zones, regex("[^\\.]+\\.[^\\.]+$", server.fqdn))
    ])
    error_message = "FQDN must be under one of the defined DNS zones (${join(", ", var.dns_zones)})."
  }

  validation {
    condition = alltrue([
      for server in var.servers :
      contains(["hourly", "monthly"], server.subscription_period)
    ])
    error_message = "Subscription period must be hourly or monthly."
  }
}
