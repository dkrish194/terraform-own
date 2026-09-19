locals {
  common_tags = {
    project = var.project
    environrment = var.environment   
  }

  az_names = sort(slice(data.aws_availability_zones.AZs.names,0,2))
#   rever_text_after_sort = sort(var.rever_text)
    public_subnet_us_east_1a = aws_subnet.public[0].id
 }