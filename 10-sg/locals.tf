locals {
  # ISSUE: main.tf currently expects local.vpc_id, but this local is named name.
  # Choose one name consistently:
  name= data.aws_ssm_parameter.vpc_id.value
}