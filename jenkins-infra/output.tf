output "public_ip" {
  value = aws_instance.jenkins-master.public_ip
  }

output "public_ip_agent" {
  value = aws_instance.jenkins_agent.public_ip
  }