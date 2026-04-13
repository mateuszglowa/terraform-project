# vnetTest - Azure Virtual Network Infrastructure

A Terraform configuration for deploying Azure Virtual Networks (VNets) with subnets, resource groups, and optional VNet peering.

## Overview

This project deploys a complete Azure networking infrastructure within the `10.5.0.0/16` address space, organized into three dedicated subnets for application, data, and management layers.

## Architecture

### Network Configuration
- **VNet Address Space**: `10.5.0.0/16`
- **Environment**: Development

### Subnets

| Subnet | CIDR Block | Purpose | IPs |
|--------|-----------|---------|-----|
| subnet_app | 10.5.1.0/24 | Application tier | 256 (251 usable) |
| subnet_data | 10.5.2.0/24 | Data/Database tier | 256 (251 usable) |
| subnet_mgmt | 10.5.3.0/24 | Management/Admin | 256 (251 usable) |

### Multi-VNet Strategy

The `10.5.0.0/16` pool can be subdivided into multiple VNets using the following recommended structure:

**Option 1: Four /18 VNets (Recommended)**
- VNet-Dev: `10.5.0.0/18` (4,091 IPs)
- VNet-Test: `10.5.64.0/18` (4,091 IPs)
- VNet-Prod: `10.5.128.0/18` (4,091 IPs)
- Reserved: `10.5.192.0/18` (Future use)

## Project Structure

```
vnetTest/
├── main.tf                 # Module declarations (resource_group, network, peering)
├── variables.tf            # Input variable definitions
├── locals.tf               # Local values and computed configuration
├── provider.tf             # Azure provider configuration
├── backend.tf              # Terraform state backend configuration
├── terraform.tfvars        # Variable values (environment-specific config)
├── modules/
│   ├── resource-group/     # Resource group module
│   ├── network/            # VNet and subnet module
│   └── peering/            # VNet peering module
├── scripts/                # Deployment scripts
└── README.md               # This file
```

## Prerequisites

- Terraform >= 1.0
- Azure CLI authenticated: `az login`
- Appropriate Azure subscription permissions
- Terraform state backend configured (see `backend.tf`)

## Configuration

### Variables (terraform.tfvars)

The following sections are configured in `terraform.tfvars`:

#### Azure Tenant & Subscription
```hcl
subscription_id = "75e8aac1-d90c-4d46-b9af-e73a819a4968"
tenant_id       = "4ce7bca3-7d98-4d2d-afb5-a9bbc223460e"
```

#### Environment Configuration
```hcl
location    = "westus"
environment = "development"
suffix      = "vnettest"
```

#### Resource Naming
```hcl
resource_group_name_pattern = "rg-vnettest-dev"
vnet_name                   = "vnet-vnettest-dev"
```

#### Network Configuration
```hcl
vnet_address_space = ["10.5.0.0/16"]

subnets = {
  subnet_app = {
    address_prefixes = ["10.5.1.0/24"]
  }
  subnet_data = {
    address_prefixes = ["10.5.2.0/24"]
  }
  subnet_mgmt = {
    address_prefixes = ["10.5.3.0/24"]
  }
}
```

#### Common Tags
Applied to all resources:
```hcl
common_tags = {
  owner       = "matglo"
  deployed_by = "matglo"
  managed_by  = "matglo"
  department  = "vnettest"
  cost_center = "noCostCenter"
}
```

#### VNet Peering (Optional)
```hcl
enable_peering   = false
remote_vnet_name = ""
remote_vnet_id   = ""
```

## Usage

### 1. Initialize Terraform
```bash
terraform init
```

### 2. Validate Configuration
```bash
terraform validate
```

### 3. Plan Deployment
```bash
terraform plan -out=main.tfplan
```

### 4. Apply Configuration
```bash
terraform apply main.tfplan
```

### 5. Destroy Resources (if needed)
```bash
terraform destroy
```

## Enabling VNet Peering

To enable peering with a remote VNet, update `terraform.tfvars`:

```hcl
enable_peering   = true
remote_vnet_name = "remote-vnet-name"
remote_vnet_id   = "/subscriptions/{subscription-id}/resourceGroups/{rg-name}/providers/Microsoft.Network/virtualNetworks/{vnet-name}"
```

Then:
```bash
terraform plan -out=main.tfplan
terraform apply main.tfplan
```

## Outputs

Available outputs after deployment:
- Resource group name and location
- VNet ID and name
- Subnet IDs and properties
- Common tags

View outputs:
```bash
terraform output
```

## Environment-Specific Configuration

To create environment-specific tfvars files:

```bash
# Create dev configuration
cp terraform.tfvars terraform.dev.tfvars
# Edit terraform.dev.tfvars with dev-specific values

# Deploy using dev config
terraform plan -var-file="terraform.dev.tfvars" -out=dev.tfplan
terraform apply dev.tfplan
```

## Troubleshooting

### Terraform Init Fails
```bash
rm -rf .terraform .terraform.lock.hcl
terraform init -backend=false
```

### Validation Errors
```bash
terraform validate
```

### Common Issues
- **Invalid CIDR**: Ensure subnet CIDRs fall within VNet address space
- **Duplicate names**: Check resource naming doesn't conflict with existing resources
- **Authentication**: Run `az login` and verify subscription access

## Best Practices

1. **State Management**: Ensure `backend.tf` is configured to store state remotely
2. **Naming Conventions**: Use consistent naming with environment suffix
3. **Tagging**: Apply common tags for cost tracking and governance
4. **Subnet Sizing**: Plan subnet sizes based on workload IP requirements
5. **Peering Security**: Use peering with proper RBAC and NSG rules

## Contributing

When modifying configuration:
1. Update `terraform.tfvars` for variable changes
2. Run `terraform validate` before committing
3. Document any new variables in `variables.tf`
4. Update this README if changing structure or usage

## Support

For issues or questions:
- Check Terraform Azure provider documentation: https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs
- Review Azure VNet documentation: https://docs.microsoft.com/azure/virtual-network/

## License

Internal project for vnettest deployment
