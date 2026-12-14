output "vm_id_list" {
  value = [for item in azurerm_virtual_machine.main : item.id]
}
output "vm_name_list" {
  value = [for item in azurerm_virtual_machine.main : upper(item.name)]
}
output "vm_tags_list" {
  value = join(",", [for item in azurerm_virtual_machine.main : item.tags.environment])
}