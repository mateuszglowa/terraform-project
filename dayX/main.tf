
resource "azurerm_resource_group" "day07_rg" {
  name = "RG-Day07-001"
  location = var.location
  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
  }
}

#add Network 

#NSG with SSH open to the world
resource "azurerm_network_security_group" "day07_nsg" {
  name                = "day07-nsg"
  location            = azurerm_resource_group.day07_rg.location
  resource_group_name = azurerm_resource_group.day07_rg.name

  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
    }
}

resource "azurerm_network_security_rule" "lx_nsg_ssh_rule" {
  name                        = "SSH-Outbound"
  priority                    = 100
  direction                   = "Outbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = azurerm_resource_group.day07_rg.name
  network_security_group_name = azurerm_network_security_group.day07_nsg.name
}

resource "azurerm_virtual_network" "day07_vnet" {
  name                = "day07-vnet"
  location            = azurerm_resource_group.day07_rg.location
  resource_group_name = azurerm_resource_group.day07_rg.name
  address_space       = [element(var.network_config, 0)]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  subnet {
    name             = "subnet1"
    address_prefixes = ["${element(var.network_config, 1)}/${element(var.network_config, 3)}"]
  }

  tags = { 
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
    }
}


resource "azurerm_subnet" "lx_subnet" {
  name                 = "lx-subnet"
  resource_group_name  = azurerm_resource_group.day07_rg.name
  virtual_network_name = azurerm_virtual_network.day07_vnet.name
  address_prefixes     = ["${element(var.network_config, 2)}/${element(var.network_config, 3)}"]

}

resource "azurerm_subnet_network_security_group_association" "subnet_nsg_association" {
  subnet_id                 = azurerm_subnet.lx_subnet.id
  network_security_group_id = azurerm_network_security_group.day07_nsg.id
}

resource "azurerm_network_interface" "lx_nic" {
  name                = "lx-vm-nic"
  location            = azurerm_resource_group.day07_rg.location
  resource_group_name = azurerm_resource_group.day07_rg.name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.lx_subnet.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "lx_vm" {
  name                = "lx-machine"
  resource_group_name = azurerm_resource_group.day07_rg.name
  location            = azurerm_resource_group.day07_rg.location
  size                = element(tolist(var.vm_allowed_values), 1)
  admin_username      = "adminuser"
  network_interface_ids = [
    azurerm_network_interface.lx_nic.id,
  ]

  admin_ssh_key {
    username   = "adminuser"
    public_key = file("~/.ssh/id_rsa_lx_vm.pem.pub")
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

#Add one Public Load Balancer with one backend pool and one health probe
resource "azurerm_public_ip" "day07_public_ip" {
  name                = "day07-public-ip"
  location            = azurerm_resource_group.day07_rg.location
  resource_group_name = azurerm_resource_group.day07_rg.name
  allocation_method   = "Static"
}

resource "azurerm_lb" "day07_lb" {
  name                = "day07-load-balancer"
  location            = azurerm_resource_group.day07_rg.location
  resource_group_name = azurerm_resource_group.day07_rg.name
  sku                 = "Basic"

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.day07_public_ip.id
  }

  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
  }
}