terraform {
  backend "azurerm" {
    resource_group_name  = "rg-tfstate"
    storage_account_name = "tfstate184622545"
    container_name       = "tfstate"
    key                  = "wing.tfstate"
  }
}
