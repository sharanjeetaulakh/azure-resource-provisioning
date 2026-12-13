rgs = {
  rg01 = {
    name     = "rg-nextops"
    location = "Southeast Asia"
  }
}



postgresql_flexibles = {
  psql01 = {
    name                          = "psql-server-nextops"
    resource_group_name           = "rg-nextops"
    location                      = "Southeast Asia"
    version                       = "12"
    administrator_login           = "nextopsadmin"
    administrator_password        = "Jor@war123456789"
    zone                          = "1"
    storage_mb                    = 32768
    storage_tier                  = "P4"
    sku_name                      = "GP_Standard_D4ds_v5"
    public_network_access_enabled = true
  }
}

firewall_rules = {
  rule01 = {
    name             = "AllowAllAzureServices"
    server_key       = "psql01"
    start_ip_address = "0.0.0.0"
    end_ip_address   = "0.0.0.0"
  }
  rule02 = {
    name             = "ClientIPAddress"
    server_key       = "psql01"
    start_ip_address = "49.43.90.230"
    end_ip_address   = "49.43.90.230"
  }
  # rule03 = {
  #   name             = "AllowAllIPs"
  #   server_key       = "psql01"
  #   start_ip_address = "0.0.0.0"
  #   end_ip_address   = "255.255.255.255"
  # }
}