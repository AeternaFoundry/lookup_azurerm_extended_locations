data "azurerm_extended_locations" "extended_locations_lookup" {
  for_each = var.extended_locations_lookup

  location = each.value.location

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      read = timeouts.value.read
    }
  }
}

