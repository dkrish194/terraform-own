variable "bucket_name" {
  type = set(string)
  default = [
    "krishna-4",
    "krishna-5"

  ]
}
variable "org-name" {
  type    = string
  default = "my-company"
}
variable "enviornement" {
  type    = string
  default = "dev"
}