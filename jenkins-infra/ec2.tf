resource "aws_instance" "jenkins-master" {
  # for_each = var.jenkins_nodes
  ami = data.aws_ami.joindevops.id
  # instance_type = each.value.instance_type
  instance_type = "t3.small"
  user_data = file("jenkins.sh")
  tags = {
    Name = "enkins-master"
    terraform = true
    project = "roboshop"
  }



}


resource "aws_instance" "jenkins_agent" {
  ami           = data.aws_ami.joindevops.id
  instance_type = "t3.micro"
  # subnet_id = local.public_subnet_id
  # vpc_security_group_ids = [local.jenkins_sg_id]
  user_data = file("jenkins-agent.sh")

  root_block_device {
    volume_size = 50
    volume_type = "gp3"
    tags = merge(
      {
          Name = "${var.project}-${var.environment}-jenkins-agent"
      },
    # local.common_tags
    )
  }

  tags = merge(
    {
        Name = "${var.project}-${var.environment}-jenkins-agent"
    },
    # local.common_tags
  )
}