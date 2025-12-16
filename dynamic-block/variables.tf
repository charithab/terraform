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
    default = ["mongoDB", "redis", "mysql", "rabbitmq"]
}

variable "zone_id" {
  type        = string
  default     = "Z08465681OY10S8ID47N4"
  description = "description"
}

variable "domain_name" {
    default = "charitha.site"
}

variable "ingress_ports" {
    default = [ #list(map)
    {
        from_port = 22
        to_port = 22
    },
    {
        from_port = 80
        to_port = 80
    },
        {
        from_port = 8080
        to_port = 8080
    }
    ]
}