provider "azurerm" {
    features{}
}
resource "azurerm_network_security_group" "webnsg" {
  name = "webnsg38"
  resource_group_name = "TCS-TF-Labs"
  location = "centralindia"
  tags = {
    purpose = "demo nsg"
  }
}
resource "azurerm_network_security_rule" "webrule30" {
  name                        = "httpallow"
  priority                    = 1000
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "80"
  #destination_port_ranges      = ["80", "443","555-560"]
  source_address_prefix       = "*"
  destination_address_prefix  = "*"
  resource_group_name         = "TCS-TF-Labs"
  network_security_group_name = azurerm_network_security_group.webnsg.name
}