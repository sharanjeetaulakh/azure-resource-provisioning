
rgs = {
  rg01 = {
    name     ="rg-nextops-dev"
    location = "Southeast Asia"
  }
}

vnets = {
  vnet01 = {
    name                = "vnet-nextops-dev"
    location            = "Southeast Asia"
    resource_group_name = "rg-nextops-dev"
    address_space       = ["10.0.0.0/16"]

    tags = {
      Environment = "dev"
      Project     = "NextOps"
      ManagedBy   = "Terraform"
      Owner       = "DevOps"
    }
  }
}

subnets = {
  frontend = {
    name                 = "snet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}