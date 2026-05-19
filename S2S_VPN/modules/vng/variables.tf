#--------------------------------------------------------------
# VNG MODULE VARIABLES
# Received from root main.tf
#---------------------------------------------------------------
variable "create_vng" {
  description = "Set true to create new VNG. Set false if VNG already exists."
  type        = bool
  default     = true
}
variable "enable_zones" {
  description = "Enable availability zones for Public IP. Automatically set by root main.tf based on region. true for regions like eastus westus2. false for regions like westus northcentralus"
  type        = bool
  default     = false
}
# ----- From networking module ------

variable "resource_group_name" {
  description = "Resource group where VNG will be created"
  type        = string
}
variable "location" {
  description = "Azure region where VNG will be created"
  type        = string
}
variable "gateway_subnet_id" {
  description = "GatewaySubnet ID from networking module"
  type        = string
}

#---------VNG spcific variables ---------

variable "vng_name" {
  description = "Name of the Virtual Network Gateway"
  type        = string
}
variable "public_ip_name" {
  description = "Name for the Public IP address"
  type        = string
}
variable "vng_sku" {
  description = "VNG SKU e.g. VpnGw2AZ VpnGw3AZ"
  type        = string
  default     = "VpnGw2AZ"
}
variable "vng_generation" {
  description = "VNG generation - Generation1 or Generation2"
  type        = string
  default     = "Generation2"
}
variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
