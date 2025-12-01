resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
  lifecycle {
    prevent_destroy = true
  }
}

# ACR module
module "acr" {
  source   = "./modules/acr"
  rg_name  = azurerm_resource_group.rg.name
  location = var.location
  acr_name = var.acr_name
}

# Container Apps Environment
module "cae" {
  source   = "./modules/containerapps_env"
  rg_name  = azurerm_resource_group.rg.name
  location = var.location
}

module "redis_storage" {
  source = "./modules/redis_storage"

  rg_name  = azurerm_resource_group.rg.name
  location = var.location
  env_id   = module.cae.env_id

  storage_account_name = var.redis_storage_account_name
  file_share_name      = var.redis_file_share_name
  env_storage_name     = var.redis_env_storage_name
}

# Redis App
module "redis" {
  source = "./modules/redis"

  rg_name            = azurerm_resource_group.rg.name
  location           = var.location
  env_id             = module.cae.env_id
  acr_server         = module.acr.login_server
  redis_image_tag    = var.redis_image_tag
  acr_admin_username = module.acr.admin_username
  acr_admin_password = module.acr.admin_password

  env_storage_name = module.redis_storage.env_storage_name

  volume_name       = var.redis_volume_name
  volume_mount_path = var.redis_volume_mount_path
  redis_app_name    = var.redis_app_name
  target_port       = var.redis_target_port
  redis_password    = var.redis_password
}

# API App
module "webapp" {
  source                  = "./modules/webapp"
  app_name                = var.webapp_app_name
  rg_name                 = azurerm_resource_group.rg.name
  location                = var.location
  env_id                  = module.cae.env_id
  acr_server              = module.acr.login_server
  webapp_image_tag        = var.webapp_image_tag
  acr_admin_username      = module.acr.admin_username
  acr_admin_password      = module.acr.admin_password
  redis_host              = ""
  redis_port              = ""
  redis_password          = var.redis_password
  session_secret          = var.session_secret
  snowflake_account       = var.snowflake_account
  snowflake_client_id     = var.snowflake_client_id
  snowflake_client_secret = var.snowflake_client_secret
  snowflake_scope         = var.snowflake_scope
}
