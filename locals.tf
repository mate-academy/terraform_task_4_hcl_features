locals {
  nic_names = [
    "net_interface_1",
    "net_interface_2",
    "net_interface_3"
  ]

  security_rules = [
    {
      name     = "SSH"
      priority = 100
      port     = "22"
    },
    {
      name     = "HTTP"
      priority = 110
      port     = "80"
    },
    {
      name     = "HTTPS"
      priority = 120
      port     = "443"
    }
  ]
}