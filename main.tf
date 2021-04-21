terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 2.72.0"
    }
  }
}

locals {
  name_prefix = var.name_prefix != "" ? var.name_prefix : var.resource_group.name
  standard_tags = merge(var.tags, {
    Module = "containerized-applications/iac-modules/<YOUR_MODULE_NAME>"
  })
}
