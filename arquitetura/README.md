# Arquitetura do Sistema

Este diretório concentra a documentação arquitetural e os diagramas da infraestrutura proposta para o desafio da Sym.

## Estrutura
- `diagramas/`: Contém arquivos e referências aos diagramas visuais criados no Excalidraw utilizando os ícones oficiais da AWS.
- `documentacao/`: Descrição detalhada dos componentes de rede, computação, banco de dados e segurança.

## Arquitetura definida

A proposta utiliza ALB, Amazon EKS, RDS PostgreSQL, ECR, GitHub Actions, Prometheus e Grafana dentro de uma VPC com sub-redes públicas e privadas.

A descrição está em [`documentacao/arquitetura-homologacao.md`](documentacao/arquitetura-homologacao.md). O diagrama visual será incluído em `diagramas/` após ser elaborado no Excalidraw.
