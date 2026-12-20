# Infrastructure deployment

Terraform configuration for Azure infrastructure. The development root module is in `Environment/dev`; reusable resource definitions are in `Modules`.

## Development environment

The dev configuration currently declares:

- A resource group, virtual network, and subnet
- A network security group with an inbound SSH rule
- A Linux virtual machine with a private network interface

Names, location, network ranges, and VM settings are provided in `Environment/dev/terraform.tfvars`. The AzureRM provider version is pinned in `Environment/dev/providers.tf`.

## Prerequisites

- Terraform CLI
- An Azure subscription and credentials available to the AzureRM provider
- The Azure Storage account, container, and resource group configured by the `azurerm` backend in `Environment/dev/providers.tf`

Authenticate to Azure before running Terraform. The remote state backend must already exist; Terraform does not create it from this configuration.

## Configuration issues to resolve before planning

The current dev configuration is not ready to plan or apply:

- `Environment/dev/terraform.tfvars` references `module.subnet` and `module.network_security_group`. Variable files accept input values, not references to Terraform modules. Build the VM input in `Environment/dev/main.tf` using the subnet and NSG module outputs, and remove those references from the tfvars file.
- The VM password is currently stored directly in `terraform.tfvars`. Do not commit real passwords; rotate any real credential that has been committed. Terraform state can also contain sensitive values. Prefer SSH-key authentication or retrieve secrets through an approved secret-management workflow.
- The SSH rule currently allows connections from any source (`*`). Restrict it to a trusted source CIDR and enable only the access the deployment requires.
- `disable_password_authentication` is present in the input variable, but the VM resource currently hardcodes password authentication as enabled. Make the resource honor the input or remove the unused variable.

## Commands

Run formatting from the repository root:

```shell
terraform fmt -recursive
```

After resolving the configuration issues above, initialize and validate the dev root module:

```shell
cd Environment/dev
terraform init
terraform validate
terraform plan
```

Review the plan before applying:

```shell
terraform apply
```
