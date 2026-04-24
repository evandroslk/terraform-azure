resource "azurerm_storage_account" "this" {
    name = "${local.batch-name}sabatch"
    resource_group_name = azurerm_resource_group.this.name
    location = azurerm_resource_group.this.location
    account_tier = "Standard"
    account_replication_type = "LRS"
}

resource "azurerm_storage_container" "scripts" {
  name                  = "scripts"
  storage_account_name    = azurerm_storage_account.this.name
  container_access_type = "private"
}

resource "azurerm_user_assigned_identity" "batch-uami" {
  name                = "batch-uami"
  resource_group_name = azurerm_resource_group.this.name
  location = azurerm_resource_group.this.location
}

resource "azurerm_role_assignment" "container-script-batch-uami" {
  scope = "${azurerm_storage_account.this.id}/blobServices/default/containers/${azurerm_storage_container.scripts.name}"
  role_definition_name = "Storage Blob Data Reader"
  principal_id         = azurerm_user_assigned_identity.batch-uami.principal_id
}

resource "azurerm_batch_account" "this" {
  name                                = "${local.batch-name}batchacc"
  resource_group_name                 = azurerm_resource_group.this.name
  location                            = azurerm_resource_group.this.location
  pool_allocation_mode                = "BatchService"
  storage_account_id                  = azurerm_storage_account.this.id
  storage_account_authentication_mode = "StorageKeys"
}

resource "azurerm_batch_pool" "this" {
  name                = "batch-pool"
  resource_group_name = azurerm_resource_group.this.name
  account_name        = azurerm_batch_account.this.name
  display_name        = "Batch Pool"
  vm_size             = local.batch_vm_size
  node_agent_sku_id   = local.batch_sku

  network_configuration {
    subnet_id = azurerm_subnet.subnet_batch.id
    public_address_provisioning_type = "NoPublicIPAddresses"
  }

  storage_image_reference {
    publisher = "canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }

  fixed_scale {
    target_dedicated_nodes    = 1
    target_low_priority_nodes = 0
  }

  identity {
    type = "UserAssigned"

    identity_ids = [
      azurerm_user_assigned_identity.batch-uami.id
    ]
  }

  depends_on = [azurerm_role_assignment.container-script-batch-uami]
}