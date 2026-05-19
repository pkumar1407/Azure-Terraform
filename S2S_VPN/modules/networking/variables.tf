#--------------------------------------------------------------
# NETWORKING MODULE VARIABLES
#--------------------------------------------------------------
# Received from root main.tf
# Already calculated final values
#---------------------------------------------------------------
variable "resource_group_name" {
  description = "Name of the resource group to create"
  type        = string
}
variable "location" {
  description = "Azure region where resources will be created"
  type        = string
}
variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}
variable "vnet_address_space" {
  description = "Address space for the VNet e.g. 10.0.0.0/16"
  type        = string
}
variable "subnet_name" {
  description = "Name of the general purpose subnet"
  type        = string
}
variable "subnet_prefix" {
  description = "Address prefix for general subnet e.g. 10.0.1.0/24"
  type        = string
}
variable "gateway_subnet_prefix" {
  description = "Address prefix for GatewaySubnet e.g. 10.0.255.0/27"
  type        = string
}
variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
variable "create_networking" {
  description = "true = create new networking, false = already exists"
  type        = bool
  default     = true
}
