module "rg6" {
  source = "../Module/resource_group"
  rg5 = var.rgss
}

module "stg6" {
    depends_on = [ module.rg6 ]
  source = "../Module/storage_account"
  storage_account5 = var.stgac
}

module "vnet6" {
    depends_on = [ module.rg6 ]
  source = "../Module/virtual_network"
  vnet = var.vnet5
}

module "subnet6" {
    depends_on = [ module.vnet6 ]
  source = "../Module/sub_network"
  subnet = var.subnet5
}

module "nsg6" {
    depends_on = [ module.vnet6, module.subnet6]
  source = "../Module/network_security_group"
  nsg = var.nsg5
  subnet_id                 = module.subnet6.subnet_id
  network_security_group_id = module.nsg6.nsg_id
}

module "pip6" {
    depends_on = [ module.nsg6, module.vnet6 ]
  source = "../Module/public_ip"
  public_ip = var.public_ip5
}

module "nic6" {
    depends_on = [module.rg6, module.vnet6, module.subnet6 ]
  source = "../Module/network_interface_card"
  nic = var.nic5
  subnet_ids  = module.subnet6.subnet_ids  # yaha pass karo
  public_ip_id  = module.pip6.public_ip_id   # ← pip module ka output
}

module "vm6" {
  depends_on = [ module.rg6,module.vnet6,module.pip6,module.nsg6,module.nic6,module.subnet6 ]
  source = "../Module/virtual_machine"
   vm = var.vm5
   nic_ids    = module.nic6.nic_ids  # pass NIC output here
    admin_username = data.azurerm_key_vault_secret.vm_username.value
  admin_password = data.azurerm_key_vault_secret.vm_password.value
  
}

module "kv6" {
  depends_on = [ module.rg6 ]
  source = "../Module/key_vault"
  keyvault = var.kv5
}


