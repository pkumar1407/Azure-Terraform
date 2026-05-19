#--------------------------------------------------------------
# RESOURCE GROUP
# The container for all resources
# Everything else goes inside this
# Only created when create_networking = true
#--------------------------------------------------------------

resource "azurerm_resource_group" "rg" {
  count    = var.create_networking ? 1 : 0
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}
#--------------------------------------------------------------
# VIRTUAL NETWORK
# The private network for this customer
# Only created when create_networking = true
# Created inside the resource group
#--------------------------------------------------------------
resource "azurerm_virtual_network" "vnet" {
  count               = var.create_networking ? 1 : 0
  name                = var.vnet_name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg[0].name
  address_space       = [var.vnet_address_space]
  tags                = var.tags
}
#--------------------------------------------------------------
#GENERAL PURPOSE SUBNET
# Subnet for hosting any resources like VMs, App Gateways, etc
# Only created when create_networking = true
# Created inside the VNet
#--------------------------------------------------------------
resource "azurerm_subnet" "subnet" {
  count                = var.create_networking ? 1 : 0
  name                 = var.subnet_name
  resource_group_name  = azurerm_resource_group.rg[0].name
  virtual_network_name = azurerm_virtual_network.vnet[0].name
  address_prefixes     = [var.subnet_prefix]
}
#--------------------------------------------------------------
#GATEWAY SUBNET
# Required for creating VPN Gateway
# Only created when create_networking = true
# Created inside the VNet
#Azure will require this subnet to be named "GatewaySubnet" for it to recognize it as the subnet where VPN Gateway will be created
# No tags allowed on this subnet as per Azure requirements
#--------------------------------------------------------------
resource "azurerm_subnet" "gateway" {
  count                = var.create_networking ? 1 : 0
  name                 = "GatewaySubnet"
  resource_group_name  = azurerm_resource_group.rg[0].name
  virtual_network_name = azurerm_virtual_network.vnet[0].name
  address_prefixes     = [var.gateway_subnet_prefix]
}
#--------------------------------------------------------------
# DATA SOURCES
# Used to get details of already existing resources if create_networking = false
# Read existing infrastructure from Azure instead of creating new
# count=0 when creating new
#count=1 when reading existing
#--------------------------------------------------------------
data "azurerm_resource_group" "existing_rg" {
  count = var.create_networking ? 0 : 1
  name  = var.resource_group_name
}
data "azurerm_virtual_network" "existing_vnet" {
  count               = var.create_networking ? 0 : 1
  name                = var.vnet_name
  resource_group_name = var.resource_group_name
}
data "azurerm_subnet" "existing_gateway" {
  count                = var.create_networking ? 0 : 1
  name                 = "GatewaySubnet"
  virtual_network_name = var.vnet_name
  resource_group_name  = var.resource_group_name
}
#--------------------------------------------------------------
#LOCALS
# Figures out correct values regardless of
# Which scenaro was used
# create_networking = true -> Uses newly created resources
# create_networking = false -> Uses existing resources read from Azure
# VNG modules reads from here
#--------------------------------------------------------------
locals {
  resource_group_name = var.create_networking ? azurerm_resource_group.rg[0].name : data.azurerm_resource_group.existing_rg[0].name
  location            = var.create_networking ? azurerm_resource_group.rg[0].location : data.azurerm_resource_group.existing_rg[0].location
  gateway_subnet_id   = var.create_networking ? azurerm_subnet.gateway[0].id : data.azurerm_subnet.existing_gateway[0].id #The VNG module needs this ID to deploy the VPN Gateway into the correct subnet. Without this ID the VNG cannot be created.
}
