data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "main" {
    name = local.key_vault_name
    location = azurerm_resource_group.this.location
    resource_group_name = azurerm_resource_group.this.name
    tenant_id = data.azurerm_client_config.current.tenant_id
    sku_name = "standard"
    enable_rbac_authorization = true
}

resource "random_password" "mysql_secret" {
    length = 16
    special = true
    override_special = "!@#$%&*"
}

resource "azurerm_key_vault_secret" "mysql_db_secret" {
    name = "MYSQL-DB-PASSWORD"
    value = random_password.mysql_secret.result
    key_vault_id = azurerm_key_vault.main.id

    depends_on = [ 
        azurerm_role_assignment.kv_admin
     ]
}

resource "azurerm_role_assignment" "kv_admin" {
  scope                = azurerm_key_vault.main.id
  role_definition_name = "Key Vault Administrator"
  principal_id         = data.azurerm_client_config.current.object_id
}