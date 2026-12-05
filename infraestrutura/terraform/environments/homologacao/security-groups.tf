resource "aws_security_group" "application" {
  name        = "desafio-esmy-homologacao-application"
  description = "Security Group adicional dos nos que executam a aplicacao."
  vpc_id      = module.vpc.vpc_id

  egress {
    description = "Permite a aplicacao acessar servicos internos e externos necessarios"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Componente = "application-security-group"
  }
}

resource "aws_security_group" "rds" {
  name        = "desafio-esmy-homologacao-rds"
  description = "Permite acesso PostgreSQL somente a partir do Security Group da aplicacao."
  vpc_id      = module.vpc.vpc_id

  ingress {
    description     = "PostgreSQL somente a partir do Security Group da aplicacao"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.application.id]
  }

  egress {
    description = "Saida necessaria para respostas e operacoes do RDS"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Componente = "rds-security-group"
  }
}
