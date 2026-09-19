variable "project" {
  type = string
  default = "roboshop"
}
variable "environment" {
  type = string
  default = "dev"
}
variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "public_subnets" {
  type = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "rever_text" {
  default = [ "k","c","a","z"]
}
variable "private_subnets_cidrs" {
  type = list(string)
  default = [ "10.0.11.0/24","10.0.12.0/24" ]

}
variable "database_subnets_cidrs" {
  type = list(string)
  default = [ "10.0.21.0/24","10.0.22.0/24" ]
}