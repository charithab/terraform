data "aws_ami" "charitha" {
    owners = ["973714476881"]
    most_recent = true
  filter {
    name = "name"
    values = ["RHEL-9-DevOps-Practice"]
  }
}

# output "ami_id" {
#     value = data.aws_ami.charitha.id
# }