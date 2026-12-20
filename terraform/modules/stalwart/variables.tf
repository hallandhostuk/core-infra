variable "domain" {
  type = string
}

variable "transactional_fqdn" {
  type = string
}

variable "marketing_fqdn" {
  type = string
}

variable "mailboxes" {
  description = "Local parts for shared/role mailboxes on the primary domain."
  type = list(object({
    local_part  = string
    display     = string
    description = string
  }))
}

variable "aliases" {
  description = "Alias local-part -> destination addresses."
  type = list(object({
    local_part   = string
    destinations = list(string)
  }))
  default = []
}

variable "lists" {
  description = "Mailing lists if the provider supports them."
  type = list(object({
    local_part = string
    members    = list(string)
  }))
  default = []
}
