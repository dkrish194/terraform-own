# resource "aws_instance" "jenkins-instances" {
#     ami = data.aws_ami.joindevops.id
#     instance_type = "t3.micro"

  
# }


# create one on public and private nd other one in database
resource "aws_instance" "ec2" {
  ami = data.aws_ami.joindevops.id
  instance_type = "t3.micro"
  subnet_id = local.public_subnet_us_east_1a
  tags = merge(local.common_tags,{
    Name = "${var.project}-${var.environment}-ec2"
  })
}