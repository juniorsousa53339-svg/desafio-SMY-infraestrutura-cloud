# =====================================================================
# ARQUIVO: main.tf
# RESPONSABILIDADE: Provisionar a infraestrutura central de rede (VPC)
# e o cluster de containers Kubernetes (EKS) para o ambiente de homologação.
# RELACIONAMENTO: Conecta-se com rds.tf, security-groups.tf e variables.tf.
# =====================================================================

# Bloco do Módulo VPC (Virtual Private Cloud)
# O que faz: Cria uma rede isolada na AWS dividida em sub-redes públicas,
# privadas (para o EKS) e de banco de dados, além de gerenciar o NAT Gateway.
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws" # Módulo oficial da AWS mantido pela comunidade HashiCorp
  version = "~> 5.0"                        # Versão estável do módulo utilizada

  name = "desafio-esmy-homologacao"
  cidr = var.vpc_cidr # Bloco de IPs da VPC definido em variables.tf

  azs                     = var.availability_zones       # Zonas de disponibilidade (ex: us-east-1a, us-east-1b) para alta disponibilidade
  public_subnets          = var.public_subnets             # Sub-redes públicas onde o Load Balancer da AWS será posicionado
  private_subnets         = var.eks_private_subnets        # Sub-redes privadas onde os nós do EKS e pods da API Java rodarão com segurança
  database_subnets        = var.database_private_subnets   # Sub-redes privadas exclusivas para o banco PostgreSQL
  create_database_subnet_group = true                      # Cria automaticamente o grupo de sub-redes de banco exigido pelo RDS

  enable_dns_hostnames = true # Habilita nomes DNS para as instâncias dentro da VPC
  enable_dns_support   = true # Habilita resolução DNS interna da AWS

  enable_nat_gateway = true # Permite que recursos nas sub-redes privadas acessem a internet (ex: baixar pacotes)
  single_nat_gateway = true # Usa apenas uma NAT Gateway para reduzir custos no ambiente de homologação

  enable_vpn_gateway = false # Desativado pois não precisamos de VPN corporativa neste desafio

  # Tags exigidas pelo Kubernetes para que o AWS Load Balancer Controller descubra as sub-redes públicas
  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  # Tags exigidas pelo Kubernetes para sub-redes privadas (load balancers internos se necessário)
  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  # Identifica claramente a camada de banco de dados
  database_subnet_tags = {
    "SubnetType" = "database"
  }

  tags = {
    Componente = "vpc"
  }
}

# Bloco do Módulo EKS (Amazon Elastic Kubernetes Service)
# O que faz: Gerencia o plano de controle do Kubernetes e os grupos de nós (Managed Node Groups)
# onde nossa API Java rodará empacotada em containers.
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = "desafio-esmy-homologacao"
  cluster_version = var.eks_cluster_version # Versão do Kubernetes definida nas variáveis

  cluster_endpoint_public_access = true # Permite acesso ao endpoint do cluster (útil para testes e homologação)

  enable_cluster_creator_admin_permissions = true # Concede permissão de administrador ao criador do cluster no IAM

  vpc_id     = module.vpc.vpc_id          # Associa o EKS à VPC criada no módulo acima
  subnet_ids = module.vpc.private_subnets # Posiciona os nós do EKS nas sub-redes privadas para maior segurança

  # Complementos essenciais (Add-ons) gerenciados automaticamente pelo EKS
  cluster_addons = {
    coredns = {
      most_recent = true
    }

    kube-proxy = {
      most_recent = true
    }

    vpc-cni = {
      most_recent = true
    }
  }

  # Grupo de instâncias EC2 que formam os nós de processamento do cluster
  eks_managed_node_groups = {
    homologacao = {
      name           = "homologacao"
      instance_types = var.eks_node_instance_types # Tipo de instância (ex: t3.medium)

      min_size     = var.eks_node_min_size     # Quantidade mínima de nós
      desired_size = var.eks_node_desired_size # Quantidade inicial desejada de nós
      max_size     = var.eks_node_max_size     # Quantidade máxima de nós no autoscaling

      subnet_ids = module.vpc.private_subnets # Os nós rodam nas sub-redes privadas

      # Associa o Security Group da aplicação aos nós do EKS
      vpc_security_group_ids = [
        aws_security_group.application.id
      ]

      labels = {
        ambiente = "homologacao"
      }
    }
  }

  tags = {
    Componente = "eks"
  }
}
