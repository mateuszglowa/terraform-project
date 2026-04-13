terraform {
    backend "azurerm" {
        resource_group_name  = "mybackend-rg"  # Can be passed via `-backend-config=`"resource_group_name=<resource group name>"` in the `init` command.
        storage_account_name = "tfbackendstoragemgx"                      # Can be passed via `-backend-config=`"storage_account_name=<storage account name>"` in the `init` command.
        container_name       = "day14-backend-container"                       # Can be passed via `-backend-config=`"container_name=<container name>"` in the `init` command.
        key                  = "day14.terraform.tfstate"                      # Can be passed via `
    }
}