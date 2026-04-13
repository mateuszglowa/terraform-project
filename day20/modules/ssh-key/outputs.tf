output "public_key" {
  description = "OpenSSH-formatted public key"
  value       = tls_private_key.this.public_key_openssh
}

output "private_key_secret_id" {
  description = "ID of the private key secret in Key Vault"
  value       = azurerm_key_vault_secret.private_key.id
}

output "public_key_secret_id" {
  description = "ID of the public key secret in Key Vault"
  value       = azurerm_key_vault_secret.public_key.id
}