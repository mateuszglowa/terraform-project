# Terraform - Dynamic Expressions, Conditional and Splat 

1) Dynamic block 
dynamic {..}  block can be added inside resource, data, provider, provisioners, also can be nested inside parten dynamic block.

this can be used to include repeatable configurations but should not be overused to keep code easy to read. best practice is to use it when you see that you repeat yourself writing code. 

2) Conditional 
condition ? true_val : false_val

uses the value of a boolean expression to select one of two values. 

3) splat expression is a simplified for loop 
example"
  normal for:
    [for o in var.list : o.id ]
    [for o in var.list : o.interfaces[0].name]

  splat expression:
    var.list[*].id
    var.list[*].interfaces[0].name


  it does not work with map, for this you must use for loop