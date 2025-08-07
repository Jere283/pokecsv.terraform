resource "azurerm_storage_account" "sa" {
    name                     = "sa${ lower(var.project) }${ var.environment }"
    resource_group_name      = azurerm_resource_group.rg.name
    location                 = var.location
    account_tier             = "Standard"
    account_replication_type = "LRS"

    tags = var.tags
}

resource "azurerm_storage_account" "saccount2" {
    name                     = "safuncsettings${ var.environment }"
    resource_group_name      = azurerm_resource_group.rg.name
    location                 = var.location
    account_tier             = "Standard"
    account_replication_type = "LRS"

    tags = var.tags
}


