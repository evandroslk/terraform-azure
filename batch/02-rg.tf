resource "azurerm_resource_group" "this" {
    name = local.rg-name
    location = local.region
}