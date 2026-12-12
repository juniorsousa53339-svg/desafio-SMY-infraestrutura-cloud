# =====================================================================
# ARQUIVO: security-groups.tf
# RESPONSABILIDADE: Definir as regras de firewall (Security Groups)
# para controlar o tráfego de rede entre a aplicação e o banco de dados.
# RELACIONAMENTO: Utilizado pelo EKS (main.tf) e pelo RDS (rds.tf).
# =====================================================================

# Security Group da Aplicação
# O que faz: Define as permissões de rede para os nós do EKS onde rodam os containers da API.
resource "aws_security_group" "application" {
  name        = "desafio-esmy-homologacao-application"
  description = "Security Group adicional dos nos que executam a aplicacao."
  vpc_id      = module.vpc.vpc_id

  # Regra de Saída (Egress)
  # Permite que a aplicação faça requisições para qualquer destino externo (ex: APIs de terceiros, downloads)
  egress {
    description = "Permite a aplicacao acessar servicos internos e externos necessarios"
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # Protocolo -1 significa qualquer protocolo (TCP, UDP, ICMP)
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Componente = "application-security-group"
  }
}

# Security Group do Banco de Dados (RDS PostgreSQL)
# O que faz: Protege o banco de dados permitindo acesso estritamente restrito.
resource "aws_security_group" "rds" {
  name        = "desafio-esmy-homologacao-rds"
  description = "Permite acesso PostgreSQL somente a partir do Security Group da aplicacao."
  vpc_id      = module.vpc.vpc_id

  # Regra de Entrada (Ingress) - Princípio de Privilégio Mínimo
  # Libera a porta 5432 (PostgreSQL) EXCLUSIVAMENTE para recursos que possuem o Security Group da aplicação.
  ingress {
    description     = "PostgreSQL somente a partir do Security Group da aplicacao"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [aws_security_group.application.id] # Referencia cruzada garantindo segurança
  }

  # Regra de Saída (Egress)
  # Permite respostas do banco de dados de volta para a aplicação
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
