provider "azurerm" {
    features {}
    subscription_id = "3feae23c-47b9-4b49-90a0-2acf2ad2d472"
}

terraform {
  required_providers {
    azurerm = {
        source = "hashicorp/azurerm"
        version = "=4.1.0"
    }
    helm = {
        source = "hashicorp/helm"
        version = ">= 2.1.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
    
  }
}
