# locals.tf
locals {
  common_tags = {
    environment = "staging"
    owner       = "devops"
    project     = "tfvmex"
  }
}

locals {
  network_interface_names = ["interface1", "interface2", "interface3"]
}

locals {
  security_rules = [
    { name = "AllowSSH", priority = 100, port = "22", source = "10.0.0.0/16" },
    { name = "AllowHTTP", priority = 110, port = "80", source = "*" }
  ]
}