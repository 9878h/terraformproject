resource "azurerm_postgresql_flexible_server" "postgres" {
  name                   = var.server_name
  resource_group_name    = var.resource_group_name
  location               = var.location

  administrator_login    = var.admin_username
  administrator_password = var.admin_password

  version                = "14"

  sku_name               = "B_Standard_B1ms"
  storage_mb             = 32768
  tags                   = var.tags
}

resource "azurerm_postgresql_flexible_server_database" "database" {
  name      = var.database_name
  server_id = azurerm_postgresql_flexible_server.postgres.id
  collation = "en_US.utf8"
  charset   = "UTF8"
}