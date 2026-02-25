data "azurerm_key_vault_secret" "vm_username" {
  name         = "vm-username"
  key_vault_id = module.kv6.key_vault_id
}

data "azurerm_key_vault_secret" "vm_password" {
  name         = "vm-password"
  key_vault_id = module.kv6.key_vault_id
}