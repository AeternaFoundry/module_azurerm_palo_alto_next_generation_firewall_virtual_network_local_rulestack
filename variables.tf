variable "palo_alto_next_generation_firewall_virtual_network_local_rulestacks" {
  description = <<EOT
Map of palo_alto_next_generation_firewall_virtual_network_local_rulestacks, attributes below
Required:
    - name
    - resource_group_name
    - rulestack_id
    - network_profile (block):
        - egress_nat_ip_address_ids (optional)
        - public_ip_address_ids (required)
        - trusted_address_ranges (optional)
        - vnet_configuration (required, block):
            - trusted_subnet_id (optional)
            - untrusted_subnet_id (optional)
            - virtual_network_id (required)
Optional:
    - marketplace_offer_id
    - plan_id
    - tags
    - destination_nat (block):
        - backend_config (optional, block):
            - port (required)
            - public_ip_address (required)
        - frontend_config (optional, block):
            - port (required)
            - public_ip_address_id (required)
        - name (required)
        - protocol (required)
    - dns_settings (block):
        - dns_servers (optional)
        - use_azure_dns (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                 = string
    resource_group_name  = string
    rulestack_id         = string
    marketplace_offer_id = optional(string)
    plan_id              = optional(string)
    tags                 = optional(map(string))
    network_profile = object({
      egress_nat_ip_address_ids = optional(list(string))
      public_ip_address_ids     = list(string)
      trusted_address_ranges    = optional(list(string))
      vnet_configuration = object({
        trusted_subnet_id   = optional(string)
        untrusted_subnet_id = optional(string)
        virtual_network_id  = string
      })
    })
    destination_nat = optional(list(object({
      backend_config = optional(object({
        port              = number
        public_ip_address = string
      }))
      frontend_config = optional(object({
        port                 = number
        public_ip_address_id = string
      }))
      name     = string
      protocol = string
    })))
    dns_settings = optional(object({
      dns_servers   = optional(list(string))
      use_azure_dns = optional(bool)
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
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        (can(regex("^[a-zA-Z0-9-]{1,128}$", v.name))) && (!can(regex("^-|-$", v.name)))
      )
    ])
    error_message = "all of: may only contain alphanumeric characters and dashes, and must be between 1 and 128 characters in length; cannot start or end with a `-`"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        can(regex("^(/[^/]+/[^/]+)+$", v.rulestack_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        alltrue([for x in v.network_profile.public_ip_address_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.network_profile.egress_nat_ip_address_ids == null || (alltrue([for x in v.network_profile.egress_nat_ip_address_ids : can(regex("^(/[^/]+/[^/]+)+$", x))]))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        can(regex("^(/[^/]+/[^/]+)+$", v.network_profile.vnet_configuration.virtual_network_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.network_profile.vnet_configuration.trusted_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.network_profile.vnet_configuration.trusted_subnet_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.network_profile.vnet_configuration.untrusted_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.network_profile.vnet_configuration.untrusted_subnet_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.destination_nat == null || alltrue([for item in v.destination_nat : ((can(regex("^[a-zA-Z0-9-]{1,128}$", item.name))) && (!can(regex("^-|-$", item.name))))])
      )
    ])
    error_message = "all of: may only contain alphanumeric characters and dashes, and must be between 1 and 128 characters in length; cannot start or end with a `-`"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.destination_nat == null || alltrue([for item in v.destination_nat : (contains(["TCP", "UDP"], item.protocol))])
      )
    ])
    error_message = "must be one of: \"TCP\", \"UDP\""
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.destination_nat == null || alltrue([for item in v.destination_nat : (item.backend_config == null || (item.backend_config.port >= 1 && item.backend_config.port <= 65535))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.destination_nat == null || alltrue([for item in v.destination_nat : (item.frontend_config == null || (can(regex("^(/[^/]+/[^/]+)+$", item.frontend_config.public_ip_address_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.destination_nat == null || alltrue([for item in v.destination_nat : (item.frontend_config == null || (item.frontend_config.port >= 1 && item.frontend_config.port <= 65535))])
      )
    ])
    error_message = "must be between 1 and 65535"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.marketplace_offer_id == null || (length(v.marketplace_offer_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.plan_id == null || (length(v.plan_id) >= 1 && length(v.plan_id) <= 50)
      )
    ])
    error_message = "must be between 1 and 50 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.palo_alto_next_generation_firewall_virtual_network_local_rulestacks : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

