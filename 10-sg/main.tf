# module "mongodb_sg" {
#     source = "git::https://github.com/saikrishnachintala19/terraform-aws-sg.git?ref=main"
#     project = var.project
#     environment= var.environment
#     sg_name= var.mongodb_sg_name
#     vpc_id= local.vpc_id
# }

# module "redis_sg" {
#     source = "git::https://github.com/saikrishnachintala19/terraform-aws-sg.git?ref=main"
#     project = var.project
#     environment= var.environment
#     sg_name= var.redis_sg_name
#     vpc_id= local.vpc_id
# }

module "sg" {
    count = length(var.sg_names)
    source = "git::https://github.com/saikrishnachintala19/terraform-aws-sg.git?ref=main"
    # ISSUE: Use the exact input names declared by the downloaded remote module.
    project = var.project
    environment= var.environment
    # ISSUE: The module variables.tf currently declares "sg_name" (lowercase s).
    # It should be: sg_name = replace(var.sg_names[count.index], "_", "-")
    Sg_name     = replace(var.sg_names[count.index],"_","-")
    # ISSUE: locals.tf defines local.name, not local.vpc_id.
    # It should use local.name, or locals.tf should define vpc_id.
    vpc_id= local.vpc_id
  
}