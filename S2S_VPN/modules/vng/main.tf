#--------------------------------------------------------------
#PUBLIC IP ADDRESS
# Static IP for the VPN Gateway
# This is what customer configures on their end
#Firewall as the remote peer IP
# Standrd SKU is required for VNG
#---------------------------------------------------------------

#-------------------------
#PUBLIC IP ADDRESS
#Only created when create_vng is true - allows flexibility to use existing VNG if needed
#-------------------------
resource "azurerm_public_ip" "pip" {
  count               = var.create_vng ? 1 : 0
  name                = var.public_ip_name
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  zones               = var.enable_zones ? ["1", "2", "3"] : [] # Required for high availability of the VPN Gateway
  tags                = var.tags
}
# -----------------------------------------------
# VIRTUAL NETWORK GATEWAY
# Azure side of the VPN tunnel
# Deployed into GatewaySubnet
# Takes 30 to 45 minutes to create
# Most expensive resource in this project
# Only created when create_vng is true - allows flexibility to use existing VNG if needed
# -----------------------------------------------
resource "azurerm_virtual_network_gateway" "vng" {
  count               = var.create_vng ? 1 : 0
  name                = var.vng_name
  location            = var.location
  resource_group_name = var.resource_group_name
  type                = "Vpn"
  vpn_type            = "RouteBased"
  sku                 = var.vng_sku
  generation          = var.vng_generation
  active_active       = false
  enable_bgp          = false

  ip_configuration {
    name                          = "vngIpConfig"
    public_ip_address_id          = azurerm_public_ip.pip[count.index].id
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = var.gateway_subnet_id
  }
  tags = var.tags
  timeouts {
    create = "90m"
    update = "90m"
  }

}

#-------------------------------------------------------------
# Read existing VNG if create_vng is false - allows flexibility to use existing VNG if needed
#-------------------------------------------------------------
data "azurerm_virtual_network_gateway" "existing_vng" {
  count               = var.create_vng ? 0 : 1
  name                = var.vng_name
  resource_group_name = var.resource_group_name
}

#-------------------------------------------------------------
# Read existing Public IP if create_vng is false - allows flexibility to use existing VNG if needed
#-------------------------------------------------------------
data "azurerm_public_ip" "existing_pip" {
  count               = var.create_vng ? 0 : 1
  name                = var.public_ip_name
  resource_group_name = var.resource_group_name
}

#-------------------------------------------------------------
#LOCAL VARIABLES
# Used to determine which values to output based on whether we created new resources or read existing ones
# If we created new VNG, output its ID and public IP. If we used existing
#--------------------------------------------------------------
locals {
  vng_id            = var.create_vng ? azurerm_virtual_network_gateway.vng[0].id : data.azurerm_virtual_network_gateway.existing_vng[0].id
  public_ip_address = var.create_vng ? azurerm_public_ip.pip[0].ip_address : data.azurerm_public_ip.existing_pip[0].ip_address
}
