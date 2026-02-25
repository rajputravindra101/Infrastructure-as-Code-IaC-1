data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "key_vault_foreach" {

  for_each = var.keyvault
  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  enabled_for_disk_encryption = true
  tenant_id                   = "2d1d2df5-35d5-4c82-b439-19ee73190788"
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false

  sku_name = "standard"


  access_policy {
    tenant_id = data.azurerm_client_config.current.tenant_id
    object_id = data.azurerm_client_config.current.object_id

    key_permissions = [
      "Get",
    ]

    secret_permissions = [
       "Get","Set","List",
    ]

    storage_permissions = [
      "Get",
    ]
  }
}


# secret_permissions = [
#   "Get",
#   "Set",
#   "List",
# ]


