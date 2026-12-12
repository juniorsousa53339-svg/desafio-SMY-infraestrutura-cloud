# =====================================================================
# ARQUIVO: variables.tf
# RESPONSABILIDADE: Definir todas as variáveis de entrada utilizadas
# pelos módulos Terraform, permitindo customizar redes, instâncias e banco.
# RELACIONAMENTO: Utilizado por main.tf, rds.tf e alimentado por terraform.tfvars.
# =====================================================================

variable "aws_region" {
  description = "Região AWS onde a homologação será criada."
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "Bloco CIDR da VPC de homologação."
  type        = string
  default     = "10.0.0.0/16"
}

variable "availability_zones" {
  description = "Availability Zones usadas pela VPC."
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "public_subnets" {
  description = "Sub-redes públicas, uma por Availability Zone."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "eks_private_subnets" {
  description = "Sub-redes privadas para os nós do EKS."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "database_private_subnets" {
  description = "Sub-redes privadas usadas pelo DB Subnet Group do RDS."
  type        = list(string)
  default     = ["10.0.21.0/24", "10.0.22.0/24"]
}

variable "eks_cluster_version" {
  description = "Versão do Kubernetes usada pelo cluster EKS."
  type        = string
  default     = "1.31"
}

variable "eks_node_instance_types" {
  description = "Tipos de instância EC2 do Managed Node Group."
  type        = list(string)
  default     = ["t3.medium"]
}

variable "eks_node_min_size" {
  description = "Quantidade mínima de nós do Managed Node Group."
  type        = number
  default     = 1
}

variable "eks_node_desired_size" {
  description = "Quantidade inicial desejada de nós do Managed Node Group."
  type        = number
  default     = 2
}

variable "eks_node_max_size" {
  description = "Quantidade máxima de nós do Managed Node Group."
  type        = number
  default     = 3
}

variable "rds_engine_version" {
  description = "Versão principal do PostgreSQL usada no RDS."
  type        = string
  default     = "16.3"
}

variable "rds_instance_class" {
  description = "Classe da instância RDS para homologação."
  type        = string
  default     = "db.t3.micro"
}

variable "rds_database_name" {
  description = "Nome inicial do banco de dados da aplicação."
  type        = string
  default     = "appdb"
}

variable "rds_master_username" {
  description = "Usuário administrador inicial do PostgreSQL."
  type        = string
  default     = "app_admin"

  # Validação para garantir que o nome de usuário atende aos requisitos da AWS
  validation {
    condition     = can(regex("^[a-zA-Z][a-zA-Z0-9_]{0,15}$", var.rds_master_username))
    error_message = "O usuário do RDS deve começar com uma letra e ter no máximo 16 caracteres alfanuméricos ou underscore."
  }
}

variable "rds_master_password" {
  description = "Senha do usuário administrador do RDS. Defina localmente ou por variável de ambiente; não versione esse valor."
  type        = string
  sensitive   = true # Oculta a senha em logs de execução do Terraform por segurança

  # Validação para garantir tamanho mínimo e máximo exigido pelo RDS
  validation {
    condition     = length(var.rds_master_password) >= 8 && length(var.rds_master_password) <= 41
    error_message = "A senha do RDS deve ter entre 8 e 41 caracteres."
  }
}

variable "rds_allocated_storage" {
  description = "Armazenamento inicial do RDS em GiB."
  type        = number
  default     = 20

  validation {
    condition     = var.rds_allocated_storage >= 20
    error_message = "O armazenamento inicial do RDS deve ser de pelo menos 20 GiB."
  }
}

variable "rds_max_allocated_storage" {
  description = "Limite de crescimento automático do armazenamento do RDS em GiB."
  type        = number
  default     = 50

  validation {
    condition     = var.rds_max_allocated_storage >= var.rds_allocated_storage
    error_message = "O armazenamento máximo deve ser maior ou igual ao armazenamento inicial."
  }
}

variable "rds_backup_retention_period" {
  description = "Quantidade de dias de retenção dos backups automáticos do RDS."
  type        = number
  default     = 7

  validation {
    condition     = var.rds_backup_retention_period >= 0 && var.rds_backup_retention_period <= 35
    error_message = "A retenção de backup do RDS deve estar entre 0 e 35 dias."
  }
}
