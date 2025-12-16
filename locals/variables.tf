variable "project" {
    default = "Roboshop"
}

variable "environment" {
    default = "dev"
}

variable "component" {
    default = "cart"
}

variable "common_tags" {
    default = {
        Project = "Roboshop"
        Terraform = "true"
        
    }
}

# variable "final-name" {
#     default = "${var.project}-${var.environment}-${var.component}" //This wont work because a variable can't be refer another variable. For this we can use locals(locals.tf)
# }

# ec2 name = cart
# ec2 name = Roboshop-dev-cart  --> This name looks good compared with above one