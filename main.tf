
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {}
}

locals {
  tags = {
    owner = var.owner
    wing  = var.wing_name
  }

  wing_resource_name = "rg-${replace(lower(var.wing_name), " ", "-")}"
}

resource "azurerm_resource_group" "wing" {
  name     = local.wing_resource_name
  location = var.location
  tags     = merge(local.tags, { cleaned_by = "asma" })
}

resource "random_string" "suffix" {
  length  = 6
  upper   = false
  special = false
}

resource "azurerm_storage_account" "pantry" {
  name                     = "wing${random_string.suffix.result}"
  resource_group_name      = azurerm_resource_group.wing.name
  location                 = azurerm_resource_group.wing.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  tags                     = local.tags

  static_website {
    index_document = "index.html"
  }
}

resource "azurerm_storage_blob" "welcome" {
  name                   = "index.html"
  storage_account_name   = azurerm_storage_account.pantry.name
  storage_container_name = "$web"
  type                   = "Block"
  content_type           = "text/html"

  source_content = <<-HTML
    <!DOCTYPE html>
    <html>
    <head>
      <meta charset="UTF-8">
      <title>${var.wing_name}</title>
    </head>
    <body>
      <h1>Welcome to ${var.wing_name}!</h1>
      <p>Owner: ${var.owner}</p>
      <h2>Our Guests</h2>
      <p>${join(", ", var.guests)}</p>
    </body>
    </html>
  HTML
}
