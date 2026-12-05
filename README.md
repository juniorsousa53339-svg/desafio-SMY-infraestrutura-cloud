# Desafio Sym — Infraestrutura Cloud (Estágio)

Repositório oficial para o desafio técnico de estágio em Infraestrutura na **Sym**.

> **Nota:** O projeto completo, estruturado e documentado deste desafio encontra-se na branch **`master`**. Para navegar por todos os diretórios (Terraform, Kubernetes, Pipelines, Monitoramento e Relatos de IA), certifique-se de estar na branch `master`.

## 🎯 Objetivo do Projeto
Propor, estruturar e documentar uma infraestrutura de homologação na **AWS** para suportar:
- API Java executada em Apache Tomcat.
- Banco de dados PostgreSQL.
- Orquestração via Kubernetes (Amazon EKS).
- Infraestrutura como Código (IaC) com Terraform.
- Monitoramento e observabilidade com Prometheus e Grafana.
- Automação com GitHub Actions.

---

## 🧭 Guia de Avaliação para o Recrutador / Líder Técnico

Seja muito bem-vindo! Para facilitar a sua revisão e demonstração do raciocínio técnico aplicado neste desafio, organizei o repositório em trilhas objetivas. Você pode analisar os artefatos seguindo esta ordem sugerida:

1. **Arquitetura e Desenho da Solução:**
   - [Diagrama Visual da Arquitetura](arquitetura/diagramas/) — Desenho completo em PNG detalhando o fluxo de requisições, VPC, sub-redes, EKS e RDS.
   - [Documentação Arquitetural e ADR](arquitetura/documentacao/arquitetura-homologacao.md) — Justificativas técnicas das escolhas e trade-offs adotados (ex: NAT Gateway única e RDS Single-AZ para otimização de custos na homologação).

2. **Infraestrutura como Código (Terraform):**
   - [Ambiente de Homologação Terraform](infraestrutura/terraform/environments/homologacao/) — Módulos limpos e modulares contendo a VPC (`main.tf`), o cluster EKS (`main.tf`), o banco RDS PostgreSQL (`rds.tf`), o repositório ECR (`ecr.tf`) e os Security Groups restritos (`security-groups.tf`).

3. **Orquestração de Containers (Kubernetes):**
   - [Manifests Kubernetes](kubernetes/manifests/) — Arquivos YAML organizados para execução da API Java/Tomcat, incluindo `deployment.yaml`, `service.yaml`, `configmap.yaml` (integrado ao RDS) e `ingress.yaml` (para o ALB).

4. **Automação e Monitoramento (CI/CD & Observabilidade):**
   - [Pipelines GitHub Actions](pipelines/) — Workflows seguros utilizando autenticação OIDC com a AWS para validação e publicação de imagens.
   - [Monitoramento Prometheus e Grafana](monitoramento/) — Configurações Helm (`values.yaml`) para observabilidade nativa no cluster.

5. **Guia de Execução e Uso:**
   - [Guia de Aplicação](documentacao/aplicacao/guia-aplicacao.md) — Instruções passo a passo para inicialização local do Terraform e aplicação dos manifests.

6. **Relato de Utilização de Inteligência Artificial:**
   - [Relato Aprofundado de Uso de IA](uso-ia/relatorios/relato-uso-ia.md) — Descrição detalhada de como utilizei agentes especializados (`Mentor` e `Revisor`), múltiplos modelos via **OmniRoute** e supervisão humana.
   - [Engenharia de Prompts](uso-ia/prompts/) — Exemplos reais dos prompts estruturados utilizados durante o projeto.

---

## 📂 Estrutura de Diretórios
- `CLAUDE.md` — Instruções persistentes para novas sessões de IA e resumo operacional do projeto.
- `.ai/` — Contexto geral (`CLOUD.md`), regras (`RULES.md`), status (`STATUS.md`) e agentes de IA (`mentor.md`, `revisor.md`).
- `arquitetura/` — Documentação e diagramas arquiteturais.
- `infraestrutura/` — Código Terraform (módulos e ambiente de homologação).
- `kubernetes/` — Manifests Kubernetes (Deployment, Service, ConfigMap, Secrets, Namespace, Ingress).
- `pipelines/` — Workflows de automação com GitHub Actions (OIDC).
- `monitoramento/` — Configurações e propostas Prometheus/Grafana.
- `documentacao/` — Guia de uso, pré-requisitos e registros de decisões técnicas.
- `uso-ia/` — Relatório de IA, prompts estruturados e diagramas.

## 🚀 Status Atual
- **Etapa 1 a 10:** Organização, arquitetura visual/escrita, código Terraform, manifests Kubernetes, CI/CD, monitoramento e relatórios de IA 100% concluídos e revisados.

---
🤖 Desenvolvido por Luciano Junior para o desafio Sym de Infraestrutura Cloud.
