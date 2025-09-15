output "app_url" {
  description = "Public HTTPS URL of the web app"
  value       = "https://${azurerm_linux_web_app.app.default_hostname}"
}
