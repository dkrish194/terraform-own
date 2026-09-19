variable "instance_type" {
  description = "ec2 instance instance type "
  type = string
  default = "t3.micro"
}
variable "project" {
  type = string
  default = "roboshop"
}
variable "environment" {
  type = string
  default = "dev"
}