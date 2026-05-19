#-------------------------------------------------------------
# LOCALS
# Builds all resource names automatically
# From product_name, customer_name, location
# Only change terraform.tfvars to change names of all resources
#-------------------------------------------------------------

locals {
  # Resource group name
  # rg-westus-prd-apprise-intercon
  resource_group_name = "rg-${var.location}-${var.environment}-${var.product_name}-${var.customer_name}"

  # Regions that support availability zones
  zones_supported_regions = [
    "eastus",
    "eastus2",
    "westus2",
    "canadacentral",
    "centralus",
    "southcentralus",
    "uksouth"
  ]
  # Automatically detect if current region supports zones
  # No manual input needed from person filling the form
  enable_zones = contains(local.zones_supported_regions, var.location)


  # V Net Name
  # vnet-westus-prd-apprise-intercon
  vnet_name = "vnet-${var.location}-${var.environment}-${var.product_name}-${var.customer_name}"

  # General purpose subnet
  # snet-westus-prd-apprise-intercon
  subnet_name = "snet-${var.location}-${var.environment}-${var.product_name}-${var.customer_name}"

  # VNG Name
  #InterconVNG
  vng_name = "${var.customer_name}VNG"

  # Public IP name for VNG
  #Intercon_VNG_PublicIP
  public_ip_name = "${var.customer_name}_VNG_PublicIP"

  # Tags map to apply to all resources
  tags = {
    "APT-Dept"    = var.department_code
    "APT-Prod"    = var.product_code
    "managed_by"  = "terraform"
    "environment" = var.environment
  }
}
#-------------------------------------------------------------
#Module1 - Networking
# Creates or reads existing resource group, virtual network, subnets
# create_networking = true to create new networking resources, false to read existing
#-------------------------------------------------------------
module "networking" {
  source                = "./modules/networking"
  resource_group_name   = local.resource_group_name
  location              = var.location
  vnet_name             = local.vnet_name
  subnet_name           = local.subnet_name
  vnet_address_space    = var.vnet_address_space
  subnet_prefix         = var.subnet_prefix
  gateway_subnet_prefix = var.gateway_subnet_prefix
  create_networking     = var.create_networking
  tags                  = local.tags
}
#-------------------------------------------------------------
#Module2 - VNG
#Creates or reads existing Virtual Network Gateway
# Public IP
#Virtual Network Gateway
# create_vng = true to create new VNG and Public IP, false to read existing
#create_vng=false will skip creating VNG and Public IP and will read values from variables.tf to get existing resource details
#Depends on networking module completing first.
#-------------------------------------------------------------
module "vng" {
  source = "./modules/vng"
  # Scenario switch
  create_vng   = var.create_vng
  enable_zones = local.enable_zones
  # From networking module outputs
  resource_group_name = module.networking.resource_group_name
  location            = module.networking.location
  gateway_subnet_id   = module.networking.gateway_subnet_id

  #VNG specific names from locals
  vng_name       = local.vng_name
  public_ip_name = local.public_ip_name

  #VNG settings from variables
  vng_sku        = var.vng_sku
  vng_generation = var.vng_generation
  tags           = local.tags
}
#-------------------------------------------------------------
#Module3 - VPN Tunnel
# Creates Local Network Gateway and VPN Connection to establish S2S VPN tunnel
# Depends on both networking and VNG modules to complete first
# Because it needs the VNGID
#-------------------------------------------------------------
module "vpn_tunnel" {
  source   = "./modules/vpn-tunnel"
  for_each = var.vpn_tunnels
  # From networking module outputs
  resource_group_name = module.networking.resource_group_name
  location            = module.networking.location

  #From VNG module outputs
  #VNG must exist before tunnel can be created

  vng_id = module.vng.vng_id

  #Uses numeric key to match naming convention
  # "1" = > tunnel1, "2" => tunnel2
  lng_name        = "${var.customer_name}LNG${each.key}"
  connection_name = "${var.customer_name}VPN${each.key}"

  #Customer details from terraform.tfvars
  customer_public_ip = each.value.customer_public_ip
  customer_cidrs     = each.value.customer_cidrs
  tags               = local.tags
}
# -----------------------------------------------
# MOVED BLOCKS - ONE TIME MIGRATION ONLY
# Migrates state from single module to for_each
# Remove these after first successful apply
# -----------------------------------------------

# moved {
# from = module.vpn_tunnel.azurerm_local_network_gateway.lng
# to   = module.vpn_tunnel["1"].azurerm_local_network_gateway.lng
# }

# moved {
# from = module.vpn_tunnel.azurerm_virtual_network_gateway_connection.connection
# to   = module.vpn_tunnel["1"].azurerm_virtual_network_gateway_connection.connection
# }

# moved {
# from = module.vpn_tunnel.random_password.psk
# to   = module.vpn_tunnel["1"].random_password.psk
# }

