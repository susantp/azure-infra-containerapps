output "fqdn" {
  value = azurerm_container_app.redis.ingress[0].fqdn
}
output "port"{
  value = azurerm_container_app.redis.ingress[0].target_port
}
output "name" {
  value = azurerm_container_app.redis.name
}