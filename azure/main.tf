terraform {
  required_version = ">= 1.9, < 2.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  resource_provider_registrations = "none"
}

variable "admin_group_id" {
  description = "Object ID of a dedicated Microsoft Entra security group containing the learner."
  type        = string
  validation {
    condition     = can(regex("^[0-9a-fA-F]{8}(-[0-9a-fA-F]{4}){3}-[0-9a-fA-F]{12}$", var.admin_group_id))
    error_message = "Enter a group object ID (UUID)."
  }
}

variable "location" {
  type    = string
  default = "centralindia"
}

variable "vm_size" {
  type    = string
  default = "Standard_D4s_v5"
}

variable "lab_name" {
  type = string
  validation {
    condition     = can(regex("^[a-z][a-z0-9]{4,15}$", var.lab_name))
    error_message = "Use 5 to 16 lowercase letters or digits, beginning with a letter."
  }
}

resource "azurerm_resource_group" "lab" {
  name     = "rg-${var.lab_name}"
  location = var.location
  tags     = { purpose = "kubernetes-training" }
}

resource "azurerm_kubernetes_cluster" "lab" {
  name                              = "aks-${var.lab_name}"
  location                          = azurerm_resource_group.lab.location
  resource_group_name               = azurerm_resource_group.lab.name
  dns_prefix                        = var.lab_name
  sku_tier                          = "Free"
  role_based_access_control_enabled = true
  local_account_disabled            = true

  azure_active_directory_role_based_access_control {
    admin_group_object_ids = [var.admin_group_id]
    azure_rbac_enabled     = false
  }

  default_node_pool {
    name       = "system"
    vm_size    = var.vm_size
    node_count = 2
    os_sku     = "Ubuntu"
  }

  identity {
    type = "SystemAssigned"
  }

  network_profile {
    network_plugin      = "azure"
    network_plugin_mode = "overlay"
    network_policy      = "cilium"
    network_data_plane  = "cilium"
    load_balancer_sku   = "standard"
  }
}

output "cluster" {
  value = azurerm_kubernetes_cluster.lab.name
}
output "group" {
  value = azurerm_resource_group.lab.name
}
output "node_group" {
  value = azurerm_kubernetes_cluster.lab.node_resource_group
}
