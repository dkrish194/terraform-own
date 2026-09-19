locals {
  ami = data.aws_ami.radisys.id
  common_tags = {
    project = var.project,
    environment = var.environment

  }
}