resource "aws_ssm_parameter" "vpc_id" {
  type = "String"
  name = "/${var.project}/${var.environment}/vpc_id"
  value = aws_vpc.main.id
}