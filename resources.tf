# Generate Container Resource group 

resource "azurerm_resource_group" "sentinel_lab" {
    name = var.resource_group_name
    location = var.location
}


# Generate Log Analytics Workspace - where logs are stored 

resource "azurerm_log_analytics_workspace" "sentinel_workspace" {
    name = var.workspace_name
    location = azurerm_resource_group.sentinel_lab.location
    resource_group_name = azurerm_resource_group.sentinel_lab.name
    sku = "PerGB2018"
    retention_in_days = 30
}


# Enable Azure Sentinel 
resource "azurerm_sentinel_log_analytics_workspace_onboarding" "sentinel" {
    workspace_id = azurerm_log_analytics_workspace.sentinel_workspace.id
}