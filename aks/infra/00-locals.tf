locals {
    env = "dev"
    region = "westus2"
    resource_group_name = "tutorial"
    eks_name = "demo"
    eks_version = "1.33.6"
    create_spot_node_group = false
    create_workload_identity_for_storage_account = false
    create_workload_identity_for_key_vault = true
    key_vault_name = "my-key-vault-022026"
    service_account_namespace = "default"
    service_account_name = "workload-identity-sa"
}