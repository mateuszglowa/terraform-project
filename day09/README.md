#Lifecycle 

Terraform performs the following operations when you apply a configuration:

>Creates resources defined in the configuration that are not associated with a real infrastructure object in the state.
>Destroys resources that exist in the state but not in the configuration.
Updates in-place resources whose arguments have changed.
>Destroys and re-creates resources whose arguments have changed but that Terraform cannot update in-place because of remote API limitations.
>Invokes actions that are configured to run during an apply operation.


The lifecycle block accepts a rule that customizes how Terraform performs the lifecycle stages for each resource. Support for each lifecycle rule varies across Terraform configuration blocks. Refer to the reference documentation for the Terraform block you are adding to your configuration for details.

1) create_before_destroy 

Inside Resource curly brackets add below: 
lifecycle {
    create_before_destroy = true <- this first craete resurce and then delete
}

2) ignore changes

lifecycle {
    ignore_changes = [
         tags
      ]  
}


3) prevent destroy

lifecycle {
    prevent_destroy = true
}

4) precondition and postcondition
- something must be done before the resource is created 
 lifecycle {
    create_before_destroy = true
    precondition {
        condition = contains(var.allowed_location, var.location)
        error_message = "Please enter a valid location!"
    }
 }

 lifecycle {
    precondition {
      condition     = data.aws_ami.example.architecture == "x86_64"
      error_message = "The selected AMI must be for the x86_64 architecture."
    }

    postcondition {
      condition     = self.public_dns != ""
      error_message = "EC2 instance must be in a VPC that has public DNS hostnames enabled."
    }
  }