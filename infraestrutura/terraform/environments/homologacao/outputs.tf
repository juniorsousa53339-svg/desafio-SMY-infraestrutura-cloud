# =====================================================================
# ARQUIVO: outputs.tf
# RESPONSABILIDADE: Exibir informações importantes após o provisionamento
# (como o ID da VPC, endpoints do EKS, RDS e repositório ECR).
# RELACIONAMENTO: Coleta dados dos recursos criados em main.tf, rds.tf e ecr.tf.
# =====================================================================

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

output "eks_cluster_name" {
  description = "Nome do cluster EKS."
  value       = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  description = "Endpoint do plano de controle do EKS."
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_security_group_id" {
  description = "ID do Security Group criado para o cluster EKS."
  value       = module.eks.cluster_primary_security_group_id
}

output "eks_node_group_role_arn" {
  description = "ARN do IAM Role do Managed Node Group."
  value       = module.eks.eks_managed_node_groups["homologacao"].iam_role_arn
}

output "rds_instance_id" {
  description = "Identificador da instância RDS PostgreSQL."
  value       = aws_db_instance.postgresql.id
}

output "rds_endpoint" {
  description = "Endpoint privado da instância RDS PostgreSQL."
  value       = aws_db_instance.postgresql.address
}

output "rds_port" {
  description = "Porta de conexão do RDS PostgreSQL."
  value       = aws_db_instance.postgresql.port
}

output "rds_security_group_id" {
  description = "ID do Security Group do RDS PostgreSQL."
  value       = aws_security_group.rds.id
}

output "application_security_group_id" {
  description = "ID do Security Group adicional dos nós da aplicação."
  value       = aws_security_group.application.id
}

output "ecr_repository_url" {
  description = "URL do repositório ECR da aplicação."
  value       = aws_ecr_repository.api.repository_url
}

output "ecr_repository_arn" {
  description = "ARN do repositório ECR da aplicação."
  value       = aws_ecr_repository.api.arn
}
