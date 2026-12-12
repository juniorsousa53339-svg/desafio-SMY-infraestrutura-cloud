# =====================================================================
# ARQUIVO: versions.tf
# RESPONSABILIDADE: Definir a versão mínima exigida do Terraform
# e os provedores necessários (como o provider AWS).
# RELACIONAMENTO: Base para inicialização de qualquer comando Terraform.
# =====================================================================

terraform {
  required_version = ">= 1.6.0" # Exige a versão 1.6.0 ou superior do Terraform

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"     # Utiliza a versão 5.x do provedor AWS
    }
  }
}

# Configuração do Provedor AWS
# O que faz: Conecta o Terraform à sua conta AWS utilizando a região especificada nas variáveis
# e injeta tags padrão em todos os recursos criados para facilitar identificação e auditoria.
provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Projeto    = "desafio-esmy"
      Ambiente   = "homologacao"
      Gerenciado = "terraform"
    }
  }
}
