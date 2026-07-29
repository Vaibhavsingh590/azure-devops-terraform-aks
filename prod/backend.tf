terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg"
    storage_account_name = "tfstatevaibhavremote"
    container_name       = "tfstate"
    key                  = "prod.gitops.tfstate"
    use_azuread_auth     = false
    use_msi              = true
  }
}