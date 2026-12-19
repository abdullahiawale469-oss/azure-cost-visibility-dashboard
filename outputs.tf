
output "resource_group_name" {
  description = "Azure Resource Group name"
  value       = azurerm_resource_group.main.name
}

output "resource_group_location" {
  description = "Azure Resource Group location"
  value       = azurerm_resource_group.main.location
}

output "log_analytics_workspace_name" {
  description = "Log Analytics Workspace name"
  value       = azurerm_log_analytics_workspace.main.name
}

output "action_group_name" {
  description = "Azure Monitor Action Group name"
  value       = azurerm_monitor_action_group.email_alerts.name
}

output "logic_app_name" {
  description = "Logic App name"
  value       = azurerm_logic_app_workflow.cost_alert.name
}

output "budget_name" {
  description = "Azure subscription budget name"
  value       = azurerm_consumption_budget_subscription.main.name
}

output "subscription_id" {
  description = "Azure subscription ID"
  value       = data.azurerm_client_config.current.subscription_id
}
