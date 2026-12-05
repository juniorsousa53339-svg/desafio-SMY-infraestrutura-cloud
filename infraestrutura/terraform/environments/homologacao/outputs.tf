output "vpc_id" {
  description = "ID da VPC de homologação."
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "IDs das sub-redes públicas."
  value       = module.vpc.public_subnets
}

output "eks_private_subnet_ids" {
  description = "IDs das sub-redes privadas destinadas ao EKS."
  value       = module.vpc.private_subnets
}

output "database_subnet_ids" {
  description = "IDs das sub-redes privadas destinadas ao banco."
  value       = module.vpc.database_subnets
}

output "database_subnet_group_name" {
  description = "Nome do DB Subnet Group criado para o RDS."
  value       = module.vpc.database_subnet_group_name
}
