variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "vmss-lb-rg"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "eastus2"
}

variable "prefix" {
  description = "Prefix for resource names"
  type        = string
  default     = "vmss-lb"
}

variable "vm_sku" {
  description = "VM SKU for the scale set"
  type        = string
  default     = "Standard_B1s"
}

variable "nginx_instance_count" {
  description = "Number of Nginx VM instances"
  type        = number
  default     = 2
}

variable "apache_instance_count" {
  description = "Number of Apache VM instances"
  type        = number
  default     = 2
}

variable "admin_username" {
  description = "Admin username for VMs"
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Path to SSH public key file"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}
