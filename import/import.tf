# import.tf
import {
  to = aws_instance.import
  id = "i-0314fc8648d137e2b"      # from this id resource  import to above "to" resouce block
}

# resource "aws_instance" "impot" {
#   ami = local.ami
#   instance_type = var.instance_type
# }