variable "key_vault_id" {
  description = "ID of the Key Vault where the SSH keys will be stored"
  type        = string
}

variable "algorithm" {
  description = "Private key algorithm"
  type        = string
  default     = "RSA"
}

variable "rsa_bits" {
  description = "RSA key size"
  type        = number
  default     = 4096
}

variable "public_key_secret_name" {
  description = "Key Vault secret name for the SSH public key"
  type        = string
  default     = "ssh-public-key-aks"
}

variable "private_key_secret_name" {
  description = "Key Vault secret name for the SSH private key"
  type        = string
  default     = "ssh-private-key-aks"
}