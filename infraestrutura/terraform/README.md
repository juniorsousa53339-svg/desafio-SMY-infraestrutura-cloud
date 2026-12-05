# Terraform

Diretório raiz para os módulos e configurações Terraform do projeto.

## Estrutura
- `modules/`: Módulos reutilizáveis (VPC, EKS, RDS, etc.).
- `environments/homologacao/`: Configurações específicas para o ambiente de homologação.

## Progresso

### Bloco 1 — VPC

Implementado:

- VPC `10.0.0.0/16`;
- duas Availability Zones;
- sub-redes públicas;
- sub-redes privadas para o EKS;
- sub-redes privadas para o DB Subnet Group do RDS;
- Internet Gateway;
- uma NAT Gateway;
- rotas e tags para integração com o EKS.

### Bloco 2 — Amazon EKS

Implementado na proposta Terraform:

- cluster Amazon EKS;
- plano de controle gerenciado pela AWS;
- Managed Node Group em sub-redes privadas;
- instâncias `t3.medium`;
- mínimo de 1, desejado de 2 e máximo de 3 nós;
- add-ons básicos do cluster: CoreDNS, kube-proxy e VPC CNI;
- permissões administrativas iniciais para o responsável pelo Terraform.

A configuração está em `environments/homologacao/`. O Terraform não foi aplicado na AWS.
