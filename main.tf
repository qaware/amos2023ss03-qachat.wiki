terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.6.0, < 4.0.0"
    }
  }
}

locals {
  name_prefix = var.name_prefix != "" ? var.name_prefix : var.resource_group.name
  standard_tags = merge(var.tags, {
    Module = "containerized-applications/iac-modules/user/redis"
  })
}
