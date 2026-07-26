resource "azurerm_log_analytics_workspace" "shared" {
  name                = "terragoat-log-analytics-${var.environment}"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_monitor_log_profile" "logging_profile" {
  storage_account_id = azurerm_storage_account.example.id
  categories         = ["Action"]
  locations          = [var.location]
  name               = "terragoat-${var.environment}"
  retention_policy {
    enabled = true
    days    = 30
  }
}