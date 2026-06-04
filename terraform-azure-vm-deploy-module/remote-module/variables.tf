variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "location" {
  type        = string
  description = "Azure region where resources will be created"
}

variable "vnet_name" {
  type        = string
  description = "Virtual Network name"
}

variable "subnet_name" {
  type        = string
  description = "Subnet name"
}

variable "vm_name" {
  type        = string
  description = "Virtual Machine name"
}

variable "storage_account_prefix" {
  type        = string
  description = "Prefix for Storage Account name"
}

variable "ssh_key_path" {
  type        = string
  description = "Path of RSA public SSH key"
}

variable "admin_username" {
  type        = string
  default     = "azureuser"
  description = "Admin username for Azure VM"
}