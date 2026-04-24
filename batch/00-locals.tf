resource "random_id" "suffix" {
  byte_length = 4
}

locals {
    batch-name = random_id.suffix.dec
    rg-name = "teste-batch-rg"
    region = "westus2"
    batch_vm_size = "Standard_D2s_v3"
    batch_sku = "batch.node.ubuntu 24.04"
}