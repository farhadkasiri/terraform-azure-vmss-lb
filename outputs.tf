output "load_balancer_public_ip" {
  description = "Public IP address of the Load Balancer"
  value       = azurerm_public_ip.lb.ip_address
}

output "load_balancer_url" {
  description = "URL to access the application via Load Balancer"
  value       = "http://${azurerm_public_ip.lb.ip_address}"
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "nginx_vmss_id" {
  description = "ID of the Nginx VMSS"
  value       = azurerm_linux_virtual_machine_scale_set.nginx.id
}

output "apache_vmss_id" {
  description = "ID of the Apache VMSS"
  value       = azurerm_linux_virtual_machine_scale_set.apache.id
}
