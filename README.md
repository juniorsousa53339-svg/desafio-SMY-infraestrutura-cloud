# Desafio Sym — Infraestrutura Cloud (Estágio)

Repositório oficial para o desafio técnico de estágio em Infraestrutura na **Sym**.

## 🎯 Objetivo do Projeto
Propor, estruturar e documentar uma infraestrutura de homologação na **AWS** para suportar:
- API Java executada em Apache Tomcat.
- Banco de dados PostgreSQL.
- Orquestração via Kubernetes (Amazon EKS).
- Infraestrutura como Código (IaC) com Terraform.
- Monitoramento e observabilidade com Prometheus e Grafana.
- Automação com GitHub Actions.

## 📂 Estrutura de Diretórios
- `CLAUDE.md` — Instruções persistentes para novas sessões de IA e resumo operacional do projeto.
- `.ai/` — Contexto geral (`CLOUD.md`), regras (`RULES.md`), status (`STATUS.md`) e agentes de IA (`mentor.md`, `revisor.md`).
- `arquitetura/` — Documentação e diagramas arquiteturais.
- `infraestrutura/` — Código Terraform (módulos e ambiente de homologação).
- `kubernetes/` — Manifests Kubernetes (Deployment, Service, ConfigMap, Secrets, Namespace).
- `pipelines/` — Workflows de automação com GitHub Actions.
- `monitoramento/` — Configurações e dashboards Prometheus e Grafana.
- `scripts/` — Scripts utilitários de apoio.
- `documentacao/` — Guia de aplicação, pré-requisitos e registros de decisões técnicas.
- `uso-ia/` — Histórico de prompts, relatórios e uso de Inteligência Artificial.

## 🚀 Status Atual
- **Etapa 1 a 7:** Organização, arquitetura, código Terraform (VPC, EKS, RDS, ECR, SGs), manifests Kubernetes com ALB e Ingress, workflows CI/CD (OIDC) e monitoramento (Prometheus/Grafana) concluídos.
- **Etapa 8 e 9:** Guia de aplicação (`documentacao/aplicacao/`) e Relato de Utilização da IA (`uso-ia/relatorios/`) concluídos.
- **Etapa 10:** Projeto pronto para revisão final e entrega.

---
🤖 Gerenciado com auxílio de IA estruturada para o desafio Sym.
