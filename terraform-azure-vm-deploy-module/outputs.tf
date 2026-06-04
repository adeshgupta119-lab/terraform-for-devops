output "dev_environment_report" {
  value = {
    resource_group = module.dev_infra.rg_name
    vm_id          = module.dev_infra.vm_id
    private_ip     = module.dev_infra.private_ip
    public_ip      = module.dev_infra.public_ip
    vnet_id        = module.dev_infra.vnet_id
  }
}

output "staging_environment_report" {
  value = {
    resource_group = module.staging_infra.rg_name
    vm_id          = module.staging_infra.vm_id
    private_ip     = module.staging_infra.private_ip
    public_ip      = module.staging_infra.public_ip
    vnet_id        = module.staging_infra.vnet_id
  }
}

output "prod_environment_report" {
  value = {
    resource_group = module.prod_infra.rg_name
    vm_id          = module.prod_infra.vm_id
    private_ip     = module.prod_infra.private_ip
    public_ip      = module.prod_infra.public_ip
    vnet_id        = module.prod_infra.vnet_id
  }
}