output "fqdn" {
  value = azurerm_container_app.webapp.ingress[0].fqdn
}
output "name" {
  value = azurerm_container_app.webapp.name
}