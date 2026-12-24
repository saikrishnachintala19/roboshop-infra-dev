variable "project" {
    type = string
    default = "roboshop"
}
variable "environment" {
    type = string
    default = "dev"
  
}
# variable "mongodb_sg_name" {
#     default = "mongodb"
  
# }

# variable "redis_sg_name" {
#     default = "mongodb"
  
# }

variable "sg_names" {
    default = [
        "mongodb","redis","mysql","rabbitmq",
        "catalogue","user","cart","shipping","payment",
        "backend_alb",
        "frontend",
        "frontend_alb",
        "bastion","vpn"
    ]
  
}