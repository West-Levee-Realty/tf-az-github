terraform {
  backend "azurerm" {
    resource_group_name  = "rg-sttfstate16p-wlvrlt"
    storage_account_name = "sttfstate16p"
    container_name       = "tfstate"
    key                  = "github.tfstate"
    use_oidc             = true
    use_azuread_auth     = true
  }
}
