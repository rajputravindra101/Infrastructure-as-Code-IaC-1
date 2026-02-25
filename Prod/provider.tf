terraform {
  required_providers {
    azurerm = {
      source = "hashicorp/azurerm"
      version = "4.60.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "5f0130c4-e71c-427a-8b63-cdb4d2c9c114"
}