resource "aws_security_group" "jenkins-master" {
  name = "${var.project}-${var.environment}-jenkins-master"
  description = "allows TLS inbound traffic"
  egress  {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-jenkins-master"
  }

}
resource "aws_security_group" "jenkins-agent" {
  name = "${var.project}-${var.environment}-jenkins-agent"
  description = "allows TLS inbound traffic"
  egress  {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project}-${var.environment}-jenkins-agent"
  }

}