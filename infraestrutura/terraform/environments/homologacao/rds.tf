# =====================================================================
# ARQUIVO: rds.tf
# RESPONSABILIDADE: Provisionar o banco de dados relacional PostgreSQL
# utilizando o Amazon RDS para a aplicação.
# RELACIONAMENTO: Depende da VPC (main.tf) para sub-redes e do Security Group (security-groups.tf).
# =====================================================================

# Recurso aws_db_instance
# O que faz: Cria uma instância gerenciada de banco de dados PostgreSQL na AWS.
resource "aws_db_instance" "postgresql" {
  identifier = "desafio-esmy-homologacao-postgresql" # Nome identificador único do RDS na AWS

  engine         = "postgres"             # Motor do banco de dados (PostgreSQL)
  engine_version = var.rds_engine_version # Versão do PostgreSQL definida em variables.tf
  instance_class = var.rds_instance_class # Classe da instância (ex: db.t3.micro, ideal para homologação)
  port           = 5432                   # Porta padrão de comunicação do PostgreSQL

  db_name  = var.rds_database_name   # Nome inicial do banco criado automaticamente
  username = var.rds_master_username # Usuário administrador do banco
  password = var.rds_master_password # Senha do administrador (sensível, definida via variáveis)

  allocated_storage     = var.rds_allocated_storage     # Espaço inicial em disco (GiB)
  max_allocated_storage = var.rds_max_allocated_storage # Limite máximo de crescimento automático do disco (Storage Autoscaling)
  storage_type          = "gp3"                         # Tipo de armazenamento moderno, rápido e econômico
  storage_encrypted     = true                          # Habilita criptografia em repouso para segurança dos dados

  db_subnet_group_name   = module.vpc.database_subnet_group_name # Posiciona o banco nas sub-redes de banco da VPC
  vpc_security_group_ids = [aws_security_group.rds.id]           # Aplica o firewall restritivo que permite acesso apenas da aplicação
  publicly_accessible    = false                                 # Garante que o banco NÃO seja acessível diretamente pela internet

  multi_az            = false                   # Instância única (Single-AZ) para reduzir custos no ambiente de homologação
  backup_retention_period = var.rds_backup_retention_period # Dias de retenção dos backups automáticos
  deletion_protection = false                   # Proteção contra exclusão acidental (desativada para facilitar testes/destruição em homologação)
  skip_final_snapshot = true                    # Pula a criação de snapshot final ao destruir o recurso (agiliza testes)

  auto_minor_version_upgrade = true # Permite atualizações automáticas de correções menores pela AWS
  apply_immediately           = false # Aplica alterações estruturais importantes na janela de manutenção padrão

  tags = {
    Componente = "rds-postgresql"
  }
}
