# Prompt — Análise de Arquitetura e Rede

## Categoria
Análise de Arquitetura / Planejamento

## Objetivo
Estabelecer a topologia de rede inicial e avaliar a viabilidade de serviços AWS para homologação.

## Contexto Fornecido
- Escopo do desafio da Sym: API Java/Tomcat, PostgreSQL, Amazon EKS, Terraform, GitHub Actions, Prometheus e Grafana.
- Restrição: Ambiente de homologação de baixo custo, sem exigir contas AWS ativas na entrega inicial.

## Restrições
- Não sugerir arquiteturas excessivamente caras (ex: NAT Gateway por zona ou RDS Multi-AZ obrigatório).
- Manter o foco estrito no escopo técnico fornecido.

## Prompt Utilizado (Exemplo Real)
> "Atue como Mentor de Infraestrutura Cloud. Preciso propor uma arquitetura de homologação na AWS para uma API Java/Tomcat rodando no EKS com PostgreSQL. Quais são as alternativas para a rede da VPC e para o banco de dados, considerando que precisamos equilibrar custo e boas práticas de segurança?"

## Resultado Esperado
- Definição de VPC com 2 Availability Zones, sub-redes públicas (ALB), sub-redes privadas (EKS e RDS) e uma NAT Gateway otimizada para custo.
