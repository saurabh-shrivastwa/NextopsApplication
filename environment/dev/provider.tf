terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }
}

provider "azurerm" {
  features {}
}

terraform {
  backend "azurerm" {
    storage_account_name = "nextopsappsa"
    resource_group_name  = "main_rg"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}