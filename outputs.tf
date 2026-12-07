output "private_ip_address" {
  value = azurerm_linux_virtual_machine.instance.private_ip_address
}

output "public_ip_address" {
  value = azurerm_linux_virtual_machine.instance.public_ip_address
}

output "hostname" {
  value = var.hostname
}

output "instance_id" {
  value = azurerm_linux_virtual_machine.instance.id
}

output "identity" {
  value = azurerm_linux_virtual_machine.instance.identity
}

output "nic_id" {
  value = azurerm_network_interface.instance.id
}

output "os_disk_id" {
  value = azurerm_linux_virtual_machine.instance.os_disk[0].id
}

output "data_disk_ids" {
  value = { for name, disk in azurerm_managed_disk.additional : name => disk.id }
}
