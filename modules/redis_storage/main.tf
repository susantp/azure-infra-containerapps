resource "azurerm_storage_account" "this" {
  name                     = var.storage_account_name
  resource_group_name      = var.rg_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}

resource "azurerm_storage_share" "this" {
  name               = var.file_share_name
  storage_account_id = azurerm_storage_account.this.id
  quota              = 10
}

resource "azurerm_container_app_environment_storage" "this" {
  name                         = var.env_storage_name
  container_app_environment_id = var.env_id

  access_mode  = "ReadWrite"
  account_name = azurerm_storage_account.this.name
  share_name   = azurerm_storage_share.this.name
  access_key   = azurerm_storage_account.this.primary_access_key
}
