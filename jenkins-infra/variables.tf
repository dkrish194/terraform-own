# --- set method
# variable "jenkins_nodes" {
#   description = "Jenkins nodes"
#   type = set(string)
#   default = [ "jenkins-master","jenkins-agent" ]
# }


# --- map method
variable "jenkins_nodes"{
  description = "jenkins nodes"
  type = map(object({
    instance_type = string,
    name= string


  }))

  default = {
    "master" = {instance_type = "t3.small",name= "jenkins-master"}
    "agent" = {instance_type = "t3.micro",name= "jenkins-agent"}
  }
}

variable "project" {
  type = string
  default = "roboshop"
}
variable "environment" {
  type = string
  default = "dev"
}