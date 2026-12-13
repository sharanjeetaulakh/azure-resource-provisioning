resource "azurerm_postgresql_flexible_server" "postgresql_flexible" {
  for_each                      = var.postgresql_flexibles
  name                          = each.value.name
  resource_group_name           = each.value.resource_group_name
  location                      = each.value.location
  version                       = each.value.version
  administrator_login           = each.value.administrator_login
  administrator_password        = each.value.administrator_password
  zone                          = each.value.zone
  storage_mb                    = each.value.storage_mb
  storage_tier                  = each.value.storage_tier
  sku_name                      = each.value.sku_name
  public_network_access_enabled = each.value.public_network_access_enabled
}

resource "azurerm_postgresql_flexible_server_firewall_rule" "firewall_rule" {
  for_each         = var.firewall_rules
  name             = each.value.name
  server_id        = azurerm_postgresql_flexible_server.postgresql_flexible[each.value.server_key].id
  start_ip_address = each.value.start_ip_address
  end_ip_address   = each.value.end_ip_address
}

