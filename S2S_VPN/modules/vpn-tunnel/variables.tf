#-------------------------------------------------------------
# VPN TUNNEL MODULE VARIABLES
# Values received from root main.tf
#-------------------------------------------------------------

#-----------------From networking module ---------

variable "resource_group_name" {
  description = "Resource group where LNG and Connection will be created"
  type        = string
}
variable "location" {
  description = "Azure region where LNG and Connection will be created"
  type        = string
}

#-----------------From VNG module ---------

variable "vng_id" {
  description = "VNG resource ID from vng module - needed to create VPN connection"
  type        = string
}

#-----------------Customer detials from request----------

variable "lng_name" {
  description = "Name for the Local Network Gateway"
  type        = string
}

variable "customer_public_ip" {
  description = "Customer public IP address for the VPN tunnel"
  type        = string
}

variable "customer_cidrs" {
  description = "Customer on-premises CIDR ranges"
  type        = list(string)
}

variable "connection_name" {
  description = "Name for the VPN Connection"
  type        = string
}

#-------------Tags-------------

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}
