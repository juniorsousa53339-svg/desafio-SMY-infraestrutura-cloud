# =====================================================================
# ARQUIVO: ecr.tf
# RESPONSABILIDADE: Criar o repositório privado Amazon ECR (Elastic Container Registry)
# para armazenar as imagens Docker da API e configurar permissões de acesso para o EKS.
# RELACIONAMENTO: Conectado ao cluster EKS (main.tf) e à pipeline de CI/CD.
# =====================================================================

# Repositório ECR
# O que faz: Armazena com segurança as imagens de container da nossa aplicação Java.
resource "aws_ecr_repository" "api" {
  name                 = "desafio-esmy/homologacao/api"
  image_tag_mutability = "MUTABLE" # Permite sobrescrever tags (ex: 'latest'), útil em homologação

  # Varredura automática de vulnerabilidades de segurança assim que a imagem é enviada
  image_scanning_configuration {
    scan_on_push = true
  }

  # Criptografia em repouso utilizando o algoritmo padrão AES-256
  encryption_configuration {
    encryption_type = "AES256"
  }

  tags = {
    Componente = "ecr-api"
  }
}

# Política de Ciclo de Vida do ECR
# O que faz: Remove automaticamente imagens antigas para economizar espaço e custos.
resource "aws_ecr_lifecycle_policy" "api" {
  repository = aws_ecr_repository.api.name

  policy = jsonencode({
    rules = [
      {
        rulePriority = 1
        description   = "Mantem as 10 imagens mais recentes"
        selection = {
          tagStatus   = "any"
          countType   = "imageCountMoreThan"
          countNumber = 10
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
}

# Política IAM para o Node Group do EKS ler imagens do ECR
# O que faz: Concede permissão para que os nós do Kubernetes possam baixar (pull) a imagem da API.
resource "aws_iam_role_policy" "node_group_ecr_read" {
  name = "desafio-esmy-homologacao-ecr-read"
  role = module.eks.eks_managed_node_groups["homologacao"].iam_role_name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ReadApplicationImages"
        Effect = "Allow"
        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:BatchGetImage",
          "ecr:DescribeImages",
          "ecr:DescribeRepositories",
          "ecr:GetDownloadUrlForLayer"
        ]
        Resource = aws_ecr_repository.api.arn
      },
      {
        Sid    = "GetAuthorizationToken"
        Effect = "Allow"
        Action = [
          "ecr:GetAuthorizationToken"
        ]
        Resource = "*"
      }
    ]
  })
}
