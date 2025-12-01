output "webapp_url" {
  value = module.webapp.fqdn
}

output "webapp_name" {
  value = module.webapp.name
}

output "redis_name" {
  value = module.redis.name
}

output "redis_url" {
  value = module.redis.fqdn
}

output "redis_port" {
  value = module.redis.port
}

output "acr_login_server" {
  value = module.acr.login_server
}
output "resource_group_name" {
  value = azurerm_resource_group.rg.name
}
