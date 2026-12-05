module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = "desafio-esmy-homologacao"
  cidr = var.vpc_cidr

  azs                     = var.availability_zones
  public_subnets          = var.public_subnets
  private_subnets         = var.eks_private_subnets
  database_subnets        = var.database_private_subnets
  create_database_subnet_group = true

  enable_dns_hostnames = true
  enable_dns_support   = true

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_vpn_gateway = false

  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  database_subnet_tags = {
    "SubnetType" = "database"
  }

  tags = {
    Componente = "vpc"
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.0"

  cluster_name    = "desafio-esmy-homologacao"
  cluster_version = var.eks_cluster_version

  cluster_endpoint_public_access = true

  enable_cluster_creator_admin_permissions = true

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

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

  eks_managed_node_groups = {
    homologacao = {
      name           = "homologacao"
      instance_types = var.eks_node_instance_types

      min_size     = var.eks_node_min_size
      desired_size = var.eks_node_desired_size
      max_size     = var.eks_node_max_size

      subnet_ids = module.vpc.private_subnets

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
