provider "azurerm" {
  subscription_id = var.subscription_id
  features {}
}

data "azurerm_client_config" "current" {}

terraform {
  required_version = ">=0.12.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      # Pinned to 2.x: TerraGoat's resources (azurerm_mysql_server, the legacy
      # managed_disk / storage_account_network_rules schemas) were removed/changed
      # in azurerm 3.x/4.x. Pinning keeps `terraform init/validate` deterministic.
      version = "~> 2.99.0"
    }
  }
  backend "azurerm" {
  }
}
