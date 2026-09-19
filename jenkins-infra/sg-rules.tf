# -- master accepting connection from internet
resource "aws_security_group_rule" "master_internet" {
  type = "ingress"
  from_port = 0
  to_port = 0
  protocol = "-1"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = aws_security_group.jenkins-master.id
}

# -- agent accepting connection from master
resource "aws_security_group_rule" "jenkins_agnet_" {
  type = "ingress"
  from_port = 0
  to_port = 0
  protocol = "-1"
#   source_security_group_id = aws_security_group.jenkins-master
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = aws_security_group.jenkins-agent.id
}
