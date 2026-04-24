resource "azurerm_virtual_network" "this" {
    name = "vnet-test-batch"
    location = azurerm_resource_group.this.location
    resource_group_name = azurerm_resource_group.this.name
    address_space = ["10.40.0.0/16"]
}

resource "azurerm_subnet" "subnet_batch" {
    name = "subnet-batch"
    address_prefixes = ["10.40.0.0/19"]
    resource_group_name = azurerm_resource_group.this.name
    virtual_network_name = azurerm_virtual_network.this.name
}

resource "azurerm_subnet" "subnet2" {
    name = "subnet2"
    address_prefixes = ["10.40.32.0/19"]
    resource_group_name = azurerm_resource_group.this.name
    virtual_network_name = azurerm_virtual_network.this.name
}