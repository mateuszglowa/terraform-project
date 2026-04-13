how to list all env variables
/> set

Precedence:

Terraform uses the following order of precedence:

Any -var and -var-file options on the command line in the order provided and variables from HCP Terraform
Any *.auto.tfvars or *.auto.tfvars.json files in lexical order
The terraform.tfvars.json file
The terraform.tfvars file
Environment variables
The default argument of the variable block

https://developer.hashicorp.com/terraform/language/values/variables