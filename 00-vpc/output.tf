output "public_subnet_ids" {
    value = module.vpc.public_subnet.ids
}
output "private_subnet_ids" {
    value = module.vpc.private_subnet.ids
}
output "database_subnet_ids" {
    value = module.vpc.database_subnet.ids
}
output "vpc_id" {
    value = module.vpc.vpc_id
  
}