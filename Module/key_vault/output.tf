output "key_vault_id" {
  value = azurerm_key_vault.key_vault_foreach["my-kv-001"].id
}