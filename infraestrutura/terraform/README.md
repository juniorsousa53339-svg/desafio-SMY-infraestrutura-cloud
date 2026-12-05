# Terraform

Diretório raiz para os módulos e configurações Terraform do projeto.

## Estrutura
- `modules/`: Módulos reutilizáveis (VPC, EKS, RDS, etc.).
- `environments/homologacao/`: Configurações específicas para o ambiente de homologação.

## Progresso

O primeiro bloco implementado é a VPC de homologação. Ele define:

- VPC `10.0.0.0/16`;
- duas Availability Zones;
- sub-redes públicas;
- sub-redes privadas para o EKS;
- sub-redes privadas para o DB Subnet Group do RDS;
- Internet Gateway;
- uma NAT Gateway;
- rotas e tags para integração futura com o EKS.

A configuração está em `environments/homologacao/`. O Terraform não foi aplicado na AWS.
