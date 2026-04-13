terraform/
├── modules/
│   ├── networking/
│   │   ├── main.tf (vnet, subnet)
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   │
│   ├── security/
│   │   ├── main.tf (NSG, security rules)
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   │
│   ├── load_balancer/
│   │   ├── main.tf (LB, public IP, backend pool)
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── README.md
│   │
│   └── compute/
│       ├── main.tf (VMSS, autoscaling)
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md
│
├── environments/
│   ├── dev/
│   │   ├── main.tf (root orchestrator)
│   │   ├── terraform.tfvars
│   │   └── provider.tf
│   ├── staging/
│   ├── production/
│   └── shared/ (backend config)
│
└── shared/
    ├── locals.tf (environment-specific defaults)
    └── variables.tf (common variables)