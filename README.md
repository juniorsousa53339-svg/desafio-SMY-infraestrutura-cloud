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
- **Etapa 1:** Organização inicial do repositório, configuração dos agentes de IA e estruturação dos pacotes concluída.
- **Etapa 2:** Arquitetura base de homologação definida e documentada. O diagrama visual ainda será elaborado.
- Próximo passo: concluir o diagrama e iniciar o desenho dos módulos Terraform.

---
🤖 Gerenciado com auxílio de IA estruturada para o desafio Sym.
