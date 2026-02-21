resource "azurerm_user_assigned_identity" "uami-secrets" {
  name                = "uami-secretsprovider"
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
}

resource "azurerm_role_assignment" "key-vault-umai-secrets" {
    scope = azurerm_key_vault.main.id
    role_definition_name = "Key Vault Secrets User"
    principal_id = azurerm_user_assigned_identity.uami-secrets.principal_id
}

resource "azurerm_federated_identity_credential" "federated_identity_secrets" {
    count = local.create_workload_identity_for_key_vault ? 1 : 0

    name = "aks-federated-identity-secrets"
    audience = ["api://AzureADTokenExchange"]
    parent_id = azurerm_user_assigned_identity.uami-secrets.id
    resource_group_name = local.resource_group_name
    issuer = azurerm_kubernetes_cluster.this.oidc_issuer_url
    subject = "system:serviceaccount:${local.service_account_namespace}:${local.service_account_name}"
}