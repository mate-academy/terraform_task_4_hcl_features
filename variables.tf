variable "prefix" {
  description = "Prefix for Azure resources"
  type        = string
  default     = "tfvmex"
}

variable "location" {
  description = "Azure region"
  type        = string
  default     = "North Europe"
}

variable "admin_username" {
  type    = string
  default = "testadmin"
}

variable "admin_password" {
  description = "Linux VM administrator password"
  type        = string
  sensitive   = true
}

variable "admin_source_cidr" {
  description = "IP address allowed to connect through SSH"
  type        = string
}