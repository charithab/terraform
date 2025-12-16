variable "ami_id" {
    type = string
    default = "ami-09c813fb71547fc4f"
    description = "AMI ID of RHEL9"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
    description = "Instance Type of Roboshop Project"
}

variable "ec2_tags" {
    type = map(string)
    default = {
        Name = "Roboshop"
        Purpose = "variables-demo"
    }
}

variable "sg_name" {
    default = "vars-file-allow-all"
}

variable "sg_description" {
    default = "Allowing all ports from internet"
}

variable "from_port" {
    default = 0
}

variable "to_port" {
    default = 0
}

variable "cidr_blocks" {
    type = list(string)
    default = ["0.0.0.0/0"]
}

variable "sg_tags" {
    default = {
        Name = "allow-all"
    }
}

variable "environment" {
    default = "dev"
}

variable "instances" {
 //   default = ["mongoDB", "redis", "mysql", "rabbitmq"]
 // If as above we have list then we can modify it in ec2 by adding for_each = toset(var.instances) where toset refers it will change list to set. Then we need to update instance_type = "t3.micro" if we need same instance for all
    default = {
        mongoDB = "t3.micro" #each keyword is assigned for every iteration. we will get each.key and each.value
        redis= "t3.micro"
        mysql = "mysql"
        rabbitmq =  "rabbitmq"
    }
}

variable "zone_id" {
  type        = string
  default     = "Z08465681OY10S8ID47N4"
  description = "description"
}

variable "domain_name" {
    default = "charitha.site"
}