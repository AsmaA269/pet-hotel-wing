import {
  to = azurerm_resource_group.shed
  id = "/subscriptions/0f413e02-ab16-4c1c-abd8-8c96c5d07ea3/resourceGroups/rg-parrot-palace-shed"
}

resource "azurerm_resource_group" "shed" {
  name     = "rg-parrot-palace-shed"
  location = var.location
  tags     = local.tags
}
