# Pehle variable declare karein


# DEVELOPMENT
module "dev_infra" {
  source                 = "./remote-module"
  resource_group_name    = "adesh-dev-rg"
  location               = "East US 2"
  vnet_name              = "dev-vnet"
  subnet_name            = "dev-sub"
  vm_name                = "dev-vm"
  storage_account_prefix = "adeshdev"
ssh_key_path = "C:/Users/Adesh/.ssh/azure_rsa.pub"
}


# STAGING
module "staging_infra" {
  source = "./remote-module"

  resource_group_name    = "adesh-stage-rg"
  location               = "East US 2"
  vnet_name              = "stage-vnet"
  subnet_name            = "stage-sub"
  vm_name                = "stage-vm"

  admin_username         = "azureuser"

  storage_account_prefix = "adeshstage"

  ssh_key_path = "C:/Users/Adesh/.ssh/azure_rsa.pub"
}

# PRODUCTION
module "prod_infra" {
  source = "./remote-module"

  resource_group_name    = "adesh-prod-rg"
  location               = "East US 2"
  vnet_name              = "prod-vnet"
  subnet_name            = "prod-sub"
  vm_name                = "prod-vm"

  admin_username         = "azureuser"

  storage_account_prefix = "adeshprod"
ssh_key_path = "C:/Users/Adesh/.ssh/azure_rsa.pub"

}