resource "aws_instance" "Roboshop" {
    ami = data.aws_ami.charitha.id
    instance_type = "t2.micro"
    vpc_security_group_ids = [ aws_security_group.allow_all.id ]
    
    tags = {
        Name = "Roboshop"
    }
}

resource "aws_security_group" "allow_all" {
    name = "allow_all"
    description = "allow_all_description"

    ingress {
        from_port          = 0
        to_port            = 0
        protocol           = "-1"
        cidr_blocks        = ["0.0.0.0/0"]
        ipv6_cidr_blocks   = ["::/0"]
    }
    egress {
        from_port          = 0
        to_port            = 0
        protocol           = "-1"
        cidr_blocks        = ["0.0.0.0/0"]
        ipv6_cidr_blocks   = ["::/0"]
    }


    tags = {
        Name = "allow_all"
    }    

}