# ADR-001 — Arquitetura da homologação

- **Status:** Aceita
- **Data:** 05/12/2026

## Decisão

Usar uma VPC com duas Availability Zones, Application Load Balancer, Amazon EKS com Managed Node Group, Amazon RDS PostgreSQL, Amazon ECR, GitHub Actions, Prometheus e Grafana.

A aplicação e o banco ficarão em sub-redes privadas. O ALB ficará nas sub-redes públicas.

## Motivos

- atende ao requisito de Kubernetes com Amazon EKS;
- mantém a aplicação separada do banco;
- permite escalar Pods e nós do cluster;
- reduz a administração do PostgreSQL usando RDS;
- integra o fluxo de entrega com GitHub Actions e ECR;
- mantém a proposta simples para homologação.

## Alternativas consideradas

### EC2 com Auto Scaling sem EKS

Seria uma opção simples para executar uma aplicação tradicional, mas não atende ao requisito de execução em Kubernetes com Amazon EKS.

### PostgreSQL dentro do Kubernetes

Reduz a quantidade de serviços AWS, mas exige administrar armazenamento, backups e recuperação do banco. O RDS foi escolhido para reduzir essa responsabilidade.

### Serviços gerenciados de observabilidade

Amazon Managed Service for Prometheus e Amazon Managed Grafana foram considerados. Prometheus e Grafana no EKS foram escolhidos por atenderem ao escopo com menos serviços adicionais.

## Trade-offs

A proposta usa uma NAT Gateway e RDS Single-AZ para controlar o custo da homologação. Essas escolhas reduzem a disponibilidade em comparação com uma arquitetura de produção.

Para produção, seria necessário reavaliar Multi-AZ, redundância da saída da VPC, backups, segurança e observabilidade.
