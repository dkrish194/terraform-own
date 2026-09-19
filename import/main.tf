resource "aws_instance" "ec2" {
  ami = local.ami
  instance_type = var.instance_type
  tags = merge(local.common_tags,
     {
        Name = "${var.project}-${var.environment}-ec2"
     }
  )
}

# import ec2 instance from infra to terrform

# resource "aws_instance" "import" {
#     ami                                  = "ami-0220d79f3f480ecf5"
#     instance_type = var.instance_type
#     tags                                 = {
#         "Name"        = "roboshop-dev-ec2-copy"
#         "environment" = "dev"
#         "import"      = "yes"
#         "project"     = "roboshop"
#     }
#     tags_all                             = {
#         "Name"        = "roboshop-dev-ec2-copy"
#         "environment" = "dev"
#         "import"      = "yes"
#         "project"     = "roboshop"
#     }
   
# }
