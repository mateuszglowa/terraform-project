resource "tls_private_key" "this" {
  algorithm = var.algorithm
  rsa_bits  = var.rsa_bits

}

resource "azurerm_key_vault_secret" "public_key" {
  name         = var.public_key_secret_name
  value        = tls_private_key.this.public_key_openssh
  key_vault_id = var.key_vault_id

}

resource "azurerm_key_vault_secret" "private_key" {
  name         = var.private_key_secret_name
  value        = tls_private_key.this.private_key_pem
  key_vault_id = var.key_vault_id

}