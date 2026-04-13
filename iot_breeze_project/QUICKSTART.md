# IoT Breeze - Quick Start Guide

## Prerequisites
- Terraform >= 1.9.0
- Azure CLI installed and authenticated
- Valid Azure subscription

## Quick Deployment (5 minutes)

### 1. Update Provider Credentials
```bash
cd env/dev
# Edit provider.tf with your subscription and tenant IDs
nano provider.tf
```

### 2. Update Backend Configuration
```bash
# Edit backend.tf with your storage account details
nano backend.tf
```

### 3. Initialize & Deploy
```bash
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

### 4. Get IoT Hub Details
```bash
terraform output iot_hub_name
terraform output iot_hub_hostname
```

## Key Files

| File | Purpose |
|------|---------|
| `main.tf` | Defines all resources (IoT Hub, Identity, Key Vault, Monitoring) |
| `variables.tf` | Input variables with defaults |
| `terraform.tfvars` | Variable values for dev environment |
| `outputs.tf` | Outputs displayed after deployment |
| `locals.tf` | Local values (naming, tags) |
| `provider.tf` | Azure provider configuration |
| `backend.tf` | Terraform state storage configuration |

## Resource Naming Convention

```
{project_name}-{environment}-{resource_type}
```

Example: `iotbreeze-dev-iot` = IoT Hub in dev environment

Current naming uses:
- **project_name**: `iotbreeze`
- **environment**: `dev`

## Common Commands

```bash
# Initialize Terraform (first time)
terraform init

# Validate configuration
terraform validate

# Format files
terraform fmt -recursive

# Plan changes
terraform plan

# Apply changes
terraform apply

# Destroy resources
terraform destroy

# Show specific output
terraform output iot_hub_name

# Show all outputs
terraform output
```

## Variable Configuration

Edit `terraform.tfvars` to customize:

```hcl
# Azure Region
location = "centralindia"

# Environment identifier
environment = "dev"

# IoT Hub tier (S1, S2, S3 for production; B1, B2, B3 for basic)
iot_hub_sku_name = "S1"

# Number of units (1 = 400k messages/day for S1)
iot_hub_sku_capacity = 1

# Consumer group for reading messages
iot_hub_consumer_group_name = "telemetry-consumer"
```

## IoT Hub Features Deployed

✅ **Device Management**
- Register and manage IoT devices
- Device properties and twin synchronization
- Batch device operations

✅ **Message Processing**
- Device-to-cloud messaging
- Cloud-to-device commands
- Automatic routing to Event Hub

✅ **Monitoring & Diagnostics**
- Log Analytics integration
- Application Insights monitoring
- Diagnostic metrics

✅ **Security**
- Managed Identity authentication
- Key Vault integration
- TLS 1.2 encryption

## Deploy to Azure IoT Hub

### Register a Device
```bash
HUB_NAME=$(terraform output -raw iot_hub_name)
DEVICE_ID="mydevice"

az iot hub device-identity create \
  --device-id $DEVICE_ID \
  --hub-name $HUB_NAME
```

### Get Device Connection String
```bash
az iot hub device-identity show-connection-string \
  --device-id $DEVICE_ID \
  --hub-name $HUB_NAME \
  --output table
```

### Send Test Message
```bash
az iot device c2d-message send \
  --device-id $DEVICE_ID \
  --hub-name $HUB_NAME \
  --data "Hello from Cloud"
```

## Monitoring

### View IoT Hub Metrics
1. Go to Azure Portal
2. Search for "Application Insights"
3. Select `iotbreeze-dev-mon`
4. View Performance, Dependencies, Failures

### Enable Detailed Logging
1. Go to IoT Hub in Portal
2. Click "Diagnostic settings"
3. Create new setting
4. Route to Log Analytics workspace created by Terraform

## Cost Estimation (Monthly)

### SKU: S1, 1 Unit
- IoT Hub: ~$25
- Storage: ~$1 (state file)
- Log Analytics: ~$20-50 (depends on data volume)
- **Total**: ~$46-76/month

### SKU: B1, 1 Unit
- IoT Hub: ~$10
- Storage: ~$1
- Log Analytics: ~$20-30
- **Total**: ~$31-41/month

## Module Structure

```
modules/
├── iot_hub/
│   ├── main.tf        # IoT Hub resource & routing
│   ├── variables.tf   # Input parameters
│   └── outputs.tf     # Output values
├── resource_group/    # RG container
├── identity/          # Managed identity
├── key_vault/         # Secrets storage
└── monitoring/        # Log Analytics & App Insights
```

## Troubleshooting

### "Provider not installed"
```bash
terraform init
```

### "Invalid subscription ID"
Check `provider.tf`:
```bash
az account show  # Get correct subscription ID
```

### "Backend configuration error"
Verify storage account and container exist in Azure, then:
```bash
terraform init -reconfigure
```

### "Resource already exists"
```bash
# List and remove from state if needed
terraform state list
terraform state rm module.resource_group
```

## Environment Variants

To create multiple environments (dev, test, prod):

1. Copy `env/dev` to `env/test` and `env/prod`
2. Update each `terraform.tfvars` with different:
   - `environment` value
   - `iot_hub_sku_name` and capacity
   - `location` if desired

```bash
# Deploy to different environment
cd env/test
terraform init
terraform apply -var-file=terraform.tfvars
```

## Links & Resources

- **Azure IoT Hub**: https://aka.ms/iothub
- **Terraform Docs**: https://registry.terraform.io/providers/hashicorp/azurerm/latest
- **Azure CLI Docs**: https://learn.microsoft.com/cli/azure/
- **IoT Hub Pricing**: https://azure.microsoft.com/en-us/pricing/details/iot-hub/

## Support

For issues:
1. Check Terraform validation: `terraform validate`
2. Review Azure CLI login: `az account show`
3. Check resource group exists in Azure Portal
4. Review Terraform logs: `TF_LOG=DEBUG terraform plan`

## Clean Up

Remove all resources and costs:
```bash
terraform destroy
```

Confirm deletion by typing "yes" when prompted.

---

**Last Updated**: January 2026
**Terraform Version**: >= 1.9.0
**Azure Provider**: >= 4.8.0
