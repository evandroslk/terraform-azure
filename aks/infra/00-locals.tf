locals {
    env = "dev"
    region = "westus2"
    resource_group_name = "tutorial"
    eks_name = "demo"
    eks_version = "1.33.6"
    create_spot_node_group = false
    create_workload_identity = true
}