variable "name_prefix" {
  description = "Name of the acr to create and prefix for other resources. If not provided the name of the resource group will be used as a prefix."
  type        = string
  default     = ""
}

variable "resource_group" {
  description = "The resource group to use."
  type = object({
    name     = string
    location = string
  })
}

variable "tags" {
  description = "The tags to associate with all resources."
  type        = map(string)
}
