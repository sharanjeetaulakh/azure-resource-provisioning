module "resourcegroup" {
  source = "git::https://github.com/sharanjeetaulakh/azure-resource-provisioning"
  rgs    = var.rgs
}
