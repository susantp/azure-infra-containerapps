resource "azurerm_log_analytics_workspace" "law" {
  name                = var.law_cae_name
  resource_group_name = var.rg_name
  location            = var.location
  sku                 = "PerGB2018"
}

resource "azurerm_container_app_environment" "env" {
  name                       = var.cae_name
  resource_group_name        = var.rg_name
  location                   = var.location
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id

  workload_profile {
    name                  = "Consumption"
    workload_profile_type = "Consumption"
  }

  identity {
    type = "SystemAssigned"
  }
}
