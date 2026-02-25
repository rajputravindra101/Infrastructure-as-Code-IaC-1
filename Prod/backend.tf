terraform {
  backend "azurerm" {
    use_cli              = true                                    
    tenant_id            = "2d1d2df5-35d5-4c82-b439-19ee73190788"  
    subscription_id      = "5f0130c4-e71c-427a-8b63-cdb4d2c9c114"  
    resource_group_name  = "demo_rg"          
    storage_account_name = "demostg10"                             
    container_name       = "datastore"                             
    key                  = "foreach_vm.tfstate"                
  }
}
