# Resource Group (always free)
resource "azurerm_resource_group" "rg" {
  name     = "${var.prefix}-rg"
  location = var.location
  tags = { env = "demo", cost = "free-tier" }
}

# App Service Plan on FREE tier (F1)
resource "azurerm_service_plan" "plan" {
  name                = "${var.prefix}-plan"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = "F1"  # FREE tier
  tags = { env = "demo", cost = "free-tier" }
}

# Linux Web App (Node runtime; shows default Azure page if no code deployed)
resource "azurerm_linux_web_app" "app" {
  name                = "${var.prefix}-web"          # must be globally unique
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_id     = azurerm_service_plan.plan.id
  https_only          = true

  site_config {
    always_on = false   # F1 ignores this

    application_stack {
      node_version = "20-lts"
    }
  }

  app_settings = {
    "WEBSITE_RUN_FROM_PACKAGE" = "0"
  }

  tags = { env = "demo", cost = "free-tier" }
}
