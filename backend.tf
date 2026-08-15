terraform {
  backend "azurerm" {
    resource_group_name  = "8292-RG"
    storage_account_name = "st8292terraform"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }
}