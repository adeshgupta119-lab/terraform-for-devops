output "rg_name" {
  value = azurerm_resource_group.rg.name
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.vm.id
}

output "private_ip" {
  value = azurerm_linux_virtual_machine.vm.private_ip_address
}

output "public_ip" {
  value = azurerm_public_ip.pip.ip_address
}

output "vnet_id" {
  value = azurerm_virtual_network.vnet.id
}