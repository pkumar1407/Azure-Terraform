#-------------------------------------------------------------
# AUTO GENERATE PSK
#Generate a random pre-shared key for the VPN tunnel
#Fresh unique key generated on every apply
#-------------------------------------------------------------

resource "random_password" "psk" {
  length  = 14
  special = false
  upper   = true
  lower   = true
  numeric = true

}

#-------------------------------------------------------------
# LOCAL NETWORK GATEWAY
# Represents the customer's on-premises network in Azure
# Contains details about the customer's public IP and on-premises CIDR ranges
#Tells Azure what the customer side looks like
#-------------------------------------------------------------
resource "azurerm_local_network_gateway" "lng" {
  name                = var.lng_name
  location            = var.location
  resource_group_name = var.resource_group_name
  gateway_address     = var.customer_public_ip
  address_space       = var.customer_cidrs
  tags                = var.tags

}

#-------------------------------------------------------------
#VPN CONNECTION
# Represents the VPN tunnel between Azure and the customer's on-premises network
# Connects the VNG to the LNG using the generated PSK 
#This is the aztual IPsec VPN tunnel resource
# This is called implicit dependency
# The connection resource will automatically wait for the VNG and LNG to be created before it tries to create the tunnel

resource "azurerm_virtual_network_gateway_connection" "connection" {
  name                       = var.connection_name
  location                   = var.location
  resource_group_name        = var.resource_group_name
  virtual_network_gateway_id = var.vng_id
  local_network_gateway_id   = azurerm_local_network_gateway.lng.id
  type                       = "IPsec"
  shared_key                 = random_password.psk.result
  tags                       = var.tags

}
