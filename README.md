# Terraform Redis Module

[![pre-commit](https://img.shields.io/badge/pre--commit-enabled-brightgreen?logo=pre-commit&logoColor=white)](https://github.com/pre-commit/pre-commit)

This module creates ... in a provided resource group.

Example usage using only the required parameters:

``` hcl
module "<YOUR_MODULE_NAME>" {
    source = "git::https://gitlab.aldidevops.com/containerized-applications/iac-modules/<YOUR_MODULE_NAME>.git?ref=<VERSION>"

    resource_group = azurerm_resource_group.this
    # ...

    tags = local.standard_tags
}
```

## Customization

Since this project is a template, it must be customized to your own needs before using it.

The following steps must be performed as a minimum:

- Change the module name in the title of this README file.
- Add a GitLab pipeline status badge (Settings > CI/CD > General pipelines > Pipeline status).
- Change the module description of this README file.
- Change the module name in the main.tf file.
- Adopt the terraform configuration to your own needs.
- Delete this `Customization` section.

## Local Development

To following commands can be used to test local changes:

``` shell
# Fetch iac container image
$ make docker-prepare

# Reformating terraform configuration
$ make tf-fmt

# Initialising terraform configuration
$ make tf-init

# Validating terraform configuration
$ make tf-validate

# Analysing terraform configuration using checkov
$ make checkov

# Cleaning up docker image
$ make clean

# Reformating, validating and analysing terraform configuration
$ make all
```

## Specification

<!-- BEGIN_TF_DOCS -->
### Modules

No modules.

### Resources

No resources.

### Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_resource_group"></a> [resource\_group](#input\_resource\_group) | The resource group to use. | <pre>object({<br>    name     = string<br>    location = string<br>  })</pre> | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | The tags to associate with all resources. | `map(string)` | n/a | yes |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | Name of the acr to create and prefix for other resources. If not provided the name of the resource group will be used as a prefix. | `string` | `""` | no |

### Outputs

No outputs.
<!-- END_TF_DOCS -->
