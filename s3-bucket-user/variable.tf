variable "s3_buckets" {
  type    = set(string)
  default = ["user1"]
}


variable "org-name" {
  type    = string
  default = "mycompany"
}

variable "project" {
  type = string

}
variable "environment" {
  type    = string
  # default = "dev"
}