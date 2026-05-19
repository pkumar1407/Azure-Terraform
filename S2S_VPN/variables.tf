#--------------------------------------------------------------------
#PROJECT DETAILS
#--------------------------------------------------------------------
variable "subscription_id" {
  description = "Azure Subscription ID where the resources will be created"
  type        = string
}
variable "product_name" {
  description = "Product line name e.g. Apprise, IRMS360"
  type        = string
}
variable "customer_name" {
  description = "Name of the customer"
  type        = string
}
variable "location" {
  description = "Azure location where the resources will be created"
  type        = string
}
variable "environment" {
  description = "Environment name e.g. Prod, Dev, Test"
  type        = string
  default     = "prd"
}
#--------------------------------------------------------------------
#NETWORKING 
#--------------------------------------------------------------------
variable "create_networking" {
  description = "true = create new networking, false = already exists"
  type        = bool
  default     = true
}
variable "vnet_address_space" {
  description = "Address space of the Vnet Eg: 10.0.0.0/16"
  type        = string
  default     = "10.230.126.0/24"
}
variable "subnet_prefix" {
  description = "Address prefix for general subnet Eg: 10.0.1.0/24"
  type        = string
  default     = "10.230.126.0/25"
}
variable "gateway_subnet_prefix" {
  description = "Address prefix for gateway subnet Eg: 10.0.255.0/27"
  type        = string
  default     = "10.230.126.128/27"
}
#--------------------------------------------------------------------
#VNG DETAILS
#Filled per customer request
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
#--------------------------------------------------------------------
#VPN TUNNEL DETAILS
#Filled per customer request
#--------------------------------------------------------------------
variable "create_vng" {
  description = "true = create new VNG, false = VNG already exists"
  type        = bool
  default     = true
}
variable "vpn_tunnels" {
  description = "Map of VPN tunnels to create. Add one entry per site"
  type = map(object({
    customer_public_ip = string
    customer_cidrs     = list(string)
  }))
}
#--------------------------------------------------------------------
#TAGS
#--------------------------------------------------------------------
variable "department_code" {
  description = "Department code for billing tags"
  type        = string
}
variable "product_code" {
  description = "Product code for billing tags"
  type        = string
}
#--------------------------------------------------------------------
#NOTIFICATION
#--------------------------------------------------------------------
variable "requester_name" {
  description = "Name of the person requesting the project for notification purposes"
  type        = string
}
variable "requester_email" {
  description = "Email of the person requesting the project for notification purposes"
  type        = string

}
