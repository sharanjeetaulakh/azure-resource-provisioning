module "rgs" {
  source = "git::https://github.com/sharanjeetaulakh/azure-resource-provisioning.git"
  rgs    = var.rgs
}

module "postgresql_flexible" {
  source               = "../../modules/azurerm_postgresql_flexible"
  postgresql_flexibles = var.postgresql_flexibles
  firewall_rules       = var.firewall_rules
  depends_on           = [module.rgs]
}