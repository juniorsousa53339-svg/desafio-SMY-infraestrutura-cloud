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
