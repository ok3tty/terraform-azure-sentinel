variable "subscription_id" {
    description = "Azure Subscription ID"
    type = string 
}

variable "tenant_id" {
    description = "Azure Tenant ID"
    type = string 
}

variable "location" {
    description = "Azure region for all resources"
    type = string 
    default = "West US 2"
}

variable "resource_group_name" {
    description = "Name of the resource group"
    type = string 
    default = "sentinel-lab-rg"
}

variable "workspace_name" {
    description = "Name of the Log Analytics Workspace"
    type = string 
    default = "sentinel-law"
}