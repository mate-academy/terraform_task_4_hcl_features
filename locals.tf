
locals {
  vm_names = [
    "vm-1",
    "vm-2"
  ]

  nic_names = [
    for name in local.vm_names :
    "${var.prefix}-${name}-nic"
  ]

  network_interfaces = {
    for index, name in local.vm_names :
    name => local.nic_names[index]
  }

  network_security_rules = [
    {
      name                       = "SSH"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "22"
      source_address_prefix      = var.admin_source_cidr
      destination_address_prefix = "*"
    },
    {
      name                       = "HTTP"
      priority                   = 110
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_range     = "80"
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
  ]

  tags = {
    environment = "staging"
    project     = "terraform"
  }
}
