# Infrastructure deployment

Terraform configuration for Azure infrastructure. The development root module is in `Environment/dev`; reusable resource definitions are in `Modules`.
# NextOps Dashboard

## 🌿 Git Flow Branching Strategy
![Git Flow Branching Strategy](images/git-flow-branching.png.jpg)


## Development environment

The dev configuration currently declares:

- A resource group, virtual network, and subnet
- A network security group with an inbound SSH rule
- A Linux virtual machine with a private network interface
- An optional Key Vault, using Azure RBAC, plus explicit VM secret-reader grants

Names, location, network ranges, and VM settings are provided in `Environment/dev/terraform.tfvars`. The AzureRM provider version is pinned in `Environment/dev/providers.tf`.

## Using Key Vault from a Linux VM

The VM module enables a system-assigned managed identity and creates `Key Vault Secrets User` role assignments only for entries explicitly listed in `key_vault_vm_access`; it does not make secret values available to Terraform or put them in VM configuration.

1. Add a vault to `keyvault_names` in `Environment/dev/terraform.tfvars`, using a unique Azure vault name, the same tenant as the subscription, and the intended resource group and location:

   ```hcl
   keyvault_names = {
     app = {
       name                = "<globally-unique-vault-name>"
       location            = "<azure-region>"
       resource_group_name = "<resource-group-name>"
       tenant_id           = "<tenant-id>"
       sku_name            = "standard"
     }
   }
   ```

2. Add a grant mapping, for example:

   ```hcl
   key_vault_vm_access = {
     app_vm = {
       key_vault_key = "app"
       vm_key        = "app"
     }
   }
   ```

   The keys `app` must match entries in `keyvault_names` and `virtual_linux_machine_names`. The grant provides read access to secrets, not keys or certificates.
3. Store the application secret using an approved secure process (for example, Azure Portal or a secured deployment pipeline). Do not put secret values in `.tf`/`.tfvars`, command arguments, or Terraform outputs. Terraform state can contain sensitive data; protect the remote state storage and its access.
4. Run `terraform init`, `terraform validate`, and `terraform plan` from `Environment/dev`, then review and apply the plan. Role assignments can take a few minutes to propagate after deployment.
5. In an application on the VM, use an Azure SDK managed-identity credential and a Key Vault secrets client. For Python, install `azure-identity` and `azure-keyvault-secrets`, then use:

   ```python
   from azure.identity import DefaultAzureCredential
   from azure.keyvault.secrets import SecretClient

   credential = DefaultAzureCredential()
   client = SecretClient(
       vault_url="https://<vault-name>.vault.azure.net",
       credential=credential,
   )
   secret_value = client.get_secret("<secret-name>").value
   ```

   Use `secret_value` in memory and do not print or log it. For a one-time permission check with Azure CLI, install the CLI, run `az login --identity`, then run `az keyvault secret show --vault-name <vault-name> --name <secret-name> --query id -o tsv`. Querying `id` verifies access without printing the secret value.

For production reliability and security, keep grants scoped to the specific VM and vault, retain soft-delete and purge protection (enabled by this module), use a private endpoint and restricted Key Vault networking where the network design supports it, monitor Key Vault audit logs, and retry transient authorization/network errors with bounded backoff. Avoid retrieving secrets during Terraform deployment: the VM's managed identity accesses them at runtime.

## Prerequisites

- Terraform CLI
- An Azure subscription and credentials available to the AzureRM provider
- The Azure Storage account, container, and resource group configured by the `azurerm` backend in `Environment/dev/providers.tf`

Authenticate to Azure before running Terraform. The remote state backend must already exist; Terraform does not create it from this configuration.

## Existing configuration issues to resolve before planning

The current dev configuration is not ready to plan or apply:

- `Environment/dev/terraform.tfvars` references `module.subnet` and `module.network_security_group`. Variable files accept input values, not references to Terraform modules. Build the VM input in `Environment/dev/main.tf` using the subnet and NSG module outputs, and remove those references from the tfvars file.
- The VM now uses SSH public-key authentication; replace `REPLACE_WITH_OPENSSH_PUBLIC_KEY` in `Environment/dev/terraform.tfvars` with your OpenSSH public key before planning. If the previous VM password was real or has been committed, rotate it. Terraform state can also contain sensitive values.
- The SSH rule currently allows connections from any source (`*`). Restrict it to a trusted source CIDR and enable only the access the deployment requires.
- VM password authentication is disabled. The SSH public key is not a secret; keep its matching private key secure and never put it in Terraform configuration.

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
