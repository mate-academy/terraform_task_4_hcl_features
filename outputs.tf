output "vm_name_uppercase" {
  value = upper(azurerm_virtual_machine.main[0].name)
}

output "tag_values_joined" {
  value = join("-", [
    local.tags.environment,
    local.tags.project
  ])
}

output "vm_ids" {
  value = [for vm in azurerm_virtual_machine.main : vm.id]
}
