resource "azurerm_cosmosdb_sql_trigger" "cosmosdb_sql_triggers" {
  for_each = var.cosmosdb_sql_triggers

  body         = each.value.body
  container_id = each.value.container_id
  name         = each.value.name
  operation    = each.value.operation
  type         = each.value.type

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
      update = timeouts.value.update
    }
  }
}

