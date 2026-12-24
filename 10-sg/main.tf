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
    project = var.project
    environment= var.environment
    Sg_name     = replace(var.sg_names[count.index],"_","-") #we using this we replace like replace(string,substring,replacement)
    vpc_id= local.vpc_id
  
}