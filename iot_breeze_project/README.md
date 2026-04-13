# IoT Breeze - Azure IoT Hub Terraform Project

This Terraform project deploys a complete Azure IoT Hub infrastructure with all required supporting services for IoT device management and telemetry collection.

## Project Overview

The **IoT Breeze** project provisions the following Azure resources:

- **Azure IoT Hub** - Central message hub for IoT device communication
- **Resource Group** - Container for all resources
- **User-Assigned Managed Identity** - For secure authentication and authorization
- **Azure Key Vault** - For storing secrets and credentials
- **Log Analytics Workspace** - For centralized logging
- **Application Insights** - For monitoring and diagnostics

## Architecture

```
┌─────────────────────────────────────────────────┐
│          Resource Group                         │
│  ┌──────────────────────────────────────────┐  │
│  │  Azure IoT Hub                           │  │
│  │  - Device Management                     │  │
│  │  - Telemetry Collection                  │  │
│  │  - Event Hub Compatible Endpoint         │  │
│  │  - Consumer Groups                       │  │
│  └──────────────────────────────────────────┘  │
│                       ↓                         │
│  ┌──────────────────────────────────────────┐  │
│  │  User-Assigned Managed Identity          │  │
│  │  (for IoT Hub authentication)            │  │
│  └──────────────────────────────────────────┘  │
│                       ↓                         │
│  ┌──────────────────────────────────────────┐  │
│  │  Azure Key Vault                         │  │
│  │  (store connection strings & secrets)    │  │
│  └──────────────────────────────────────────┘  │
│                                                 │
│  ┌──────────────────────────────────────────┐  │
│  │  Log Analytics + Application Insights    │  │
│  │  (monitoring & diagnostics)              │  │
│  └──────────────────────────────────────────┘  │
└─────────────────────────────────────────────────┘
```

## Features

### Azure IoT Hub Features
- **SKU Options**: S1, S2, S3 (Standard), B1, B2, B3 (Basic)
- **Device Management**: Support for 1000s of connected devices
- **Telemetry Collection**: Direct device-to-cloud messaging
- **Event Hub Compatibility**: Built-in Event Hub endpoint for streaming data consumption
- **Consumer Groups**: Separate reader access for different applications
- **Message Routing**: Automatic routing of device messages to Event Hub

### Security Features
- **Managed Identity**: No credentials needed for Azure service communication
- **Key Vault Integration**: Secure storage of sensitive data
- **TLS 1.2 Minimum**: Enforced encryption for all connections

### Monitoring & Observability
- **Application Insights**: Performance monitoring and diagnostics
- **Log Analytics**: Centralized logging for all resources
- **Integration Ready**: Ready for Azure Monitor alerts and dashboards

## Project Structure

```
iot_breeze_project/
├── env/
│   └── dev/
│       ├── main.tf                 # Main configuration
│       ├── variables.tf            # Input variables
│       ├── outputs.tf              # Output values
│       ├── locals.tf               # Local variables
│       ├── provider.tf             # Provider configuration
│       ├── backend.tf              # Remote state configuration
│       └── terraform.tfvars        # Variable values
├── modules/
│   ├── iot_hub/                    # Azure IoT Hub module
│   ├── resource_group/             # Resource Group module
│   ├── identity/                   # Managed Identity module
│   ├── key_vault/                  # Key Vault module
│   └── monitoring/                 # Log Analytics & App Insights module
└── scripts/
    ├── create-backend-infra        # Script to create backend storage
    └── remove-backend-infra        # Script to remove backend storage
```

## Prerequisites

1. **Azure Account** with active subscription
2. **Terraform** >= 1.9.0
3. **Azure CLI** configured with appropriate credentials
4. **Subscription ID** and **Tenant ID** (update in `provider.tf`)

## Configuration

### Update Provider Configuration

Edit `env/dev/provider.tf` with your Azure credentials:

```hcl
provider "azurerm" {
    features {}
    subscription_id = "YOUR_SUBSCRIPTION_ID"
    tenant_id = "YOUR_TENANT_ID"
}
```

### Update Backend Configuration

Edit `env/dev/backend.tf` with your backend storage details:

```hcl
terraform {
    backend "azurerm" {
        resource_group_name  = "YOUR_BACKEND_RG"
        storage_account_name = "YOUR_STORAGE_ACCOUNT"
        container_name       = "iotbreeze-backend-container"
        key                  = "iotbreeze.terraform.tfstate"
    }
}
```

Or use the provided script to create backend infrastructure:
```bash
cd scripts
./create-backend-infra
```

### Customize Variables

Edit `env/dev/terraform.tfvars`:

```hcl
location = "centralindia"              # Azure region
environment = "dev"                    # Environment name
iot_hub_sku_name = "S1"               # IoT Hub SKU
iot_hub_sku_capacity = 1              # Number of units
iot_hub_consumer_group_name = "telemetry-consumer"
```

## Deployment

### 1. Initialize Terraform

```bash
cd env/dev
terraform init
```

### 2. Plan Deployment

```bash
terraform plan -out=tfplan
```

This will show all resources to be created.

### 3. Apply Configuration

```bash
terraform apply tfplan
```

### 4. View Outputs

```bash
terraform output
```

To get the IoT Hub connection string:
```bash
terraform output -raw iot_hub_connection_string
```

## Resource Naming Convention

All resources follow this naming pattern:
```
<project_name>-<environment>-<resource_type>
```

Examples:
- `iotbreeze-dev-iot` - IoT Hub
- `iotbreeze-dev-rg` - Resource Group
- `iotbreeze-dev-kv` - Key Vault
- `iotbreeze-dev-mon` - Monitoring resources
- `iotbreeze-dev-identity` - Managed Identity

## Key Outputs

After deployment, the following outputs are available:

| Output | Description |
|--------|-------------|
| `iot_hub_hostname` | IoT Hub hostname (e.g., `hub.azure-devices.net`) |
| `iot_hub_connection_string` | Connection string for management operations |
| `event_hub_events_endpoint` | Event Hub endpoint for telemetry consumption |
| `event_hub_events_path` | Event Hub path for telemetry |
| `consumer_group_name` | Consumer group for reading messages |
| `resource_group_name` | Resource Group name |
| `managed_identity_id` | Managed Identity resource ID |

## Using the IoT Hub

### Register a Device

```bash
az iot hub device-identity create \
  --device-id mydevice \
  --hub-name $(terraform output -raw iot_hub_name)
```

### Get Device Connection String

```bash
az iot hub device-identity show-connection-string \
  --device-id mydevice \
  --hub-name $(terraform output -raw iot_hub_name)
```

### Send Telemetry (using Azure IoT SDK)

```python
from azure.iot.device import IoTHubDeviceClient, Message

connection_string = "HostName=...;DeviceId=...;SharedAccessKey=..."
client = IoTHubDeviceClient.create_from_connection_string(connection_string)

message = Message("Hello from IoT Breeze!")
client.send_message(message)
```

## Monitoring & Troubleshooting

### View IoT Hub Metrics

Access Application Insights from Azure Portal:
1. Search for "Application Insights"
2. Select the `iotbreeze-dev-mon` resource
3. View performance metrics and logs

### Enable Diagnostics

To enable detailed diagnostics on IoT Hub:
1. Go to IoT Hub in Azure Portal
2. Click "Diagnostic settings"
3. Create a new diagnostic setting
4. Route to the Log Analytics Workspace created by this project

### Common Issues

**Issue**: Devices cannot connect
- **Solution**: Verify device connection string matches the hub hostname
- Check device certificate/key validity
- Verify network connectivity and firewall rules

**Issue**: High latency
- **Solution**: Check IoT Hub SKU capacity (increase if needed)
- Verify network connectivity to the hub
- Check device message frequency and size

**Issue**: Authentication errors
- **Solution**: Verify shared access keys haven't expired
- Check managed identity has appropriate permissions
- Regenerate device credentials if needed

## Cost Optimization

### SKU Selection

- **S1** (1 unit = 400,000 messages/day) - Recommended for development
- **S2** (1 unit = 6,000,000 messages/day) - For moderate production
- **S3** (1 unit = 300,000,000 messages/day) - For high-scale production
- **B1/B2/B3** - Cost-effective for basic operations

### Cost Saving Tips

1. Use appropriate SKU for your workload
2. Set optimal message retention (currently 1 day)
3. Enable auto-scale for devices
4. Use consumer groups efficiently
5. Monitor and adjust partition count

## Cleanup

To remove all resources and avoid ongoing costs:

```bash
terraform destroy
```

Or use the provided script:
```bash
cd scripts
./remove-backend-infra
```

## Contributing

When modifying this infrastructure:

1. Test changes in a separate environment first
2. Use `terraform plan` to review all changes
3. Follow the naming conventions
4. Update documentation with any structural changes
5. Keep modules focused and reusable

## References

- [Azure IoT Hub Documentation](https://learn.microsoft.com/azure/iot-hub/)
- [Azure Terraform Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [IoT Hub Device Development](https://learn.microsoft.com/azure/iot-develop/)
- [Azure Best Practices](https://learn.microsoft.com/azure/cloud-adoption-framework/)

## License

This Terraform configuration is provided as-is for IoT infrastructure deployment.

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review Azure IoT Hub documentation
3. Check Terraform Azure provider documentation
4. Contact your Azure support team
