#--------------------------------------------------------------
# NETWORKING MODULE OUTPUTS
# These values are passed to root main.tf
# Root main.tf passes them into other modules
#--------------------------------------------------------------
output "resource_group_name" {
  description = "Name of the resource group created or used for networking"
  value       = local.resource_group_name
}
output "location" {
  description = "Azure region of the resource group"
  value       = local.location
}
output "gateway_subnet_id" {
  description = "ID of the GatewaySubnet where the VPN Gateway will be deployed. This is required for the VNG module to deploy the VPN Gateway into the correct subnet."
  value       = local.gateway_subnet_id
}
output "vnet_name" {
  description = "Name of the virtual network"
  value       = var.vnet_name
}
