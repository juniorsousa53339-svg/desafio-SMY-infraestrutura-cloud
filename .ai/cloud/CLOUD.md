# Contexto Geral do Projeto — Desafio Sym Infraestrutura Cloud

## 1. O que é o Desafio
Este repositório contém a proposta, arquitetura, código de infraestrutura como código (IaC), manifests Kubernetes e documentação técnica para uma vaga de estágio em Infraestrutura na empresa **Sym**.

## 2. Objetivo da Infraestrutura
Desenvolver e documentar uma arquitetura de homologação robusta, segura e escalável na **AWS** para sustentar uma aplicação corporativa composta por:
- **API Java** executada em servidor de aplicação **Apache Tomcat**.
- **Banco de dados relacional PostgreSQL**.
- Orquestração de containers utilizando **Kubernetes (Amazon EKS)**.
- Provisionamento automatizado de infraestrutura via **Terraform**.
- Monitoramento de saúde, métricas e observabilidade com **Prometheus** e **Grafana**.
- Automação de validações e fluxos com **GitHub Actions**.

## 3. Cenário Atual
- O repositório foi estruturado seguindo boas práticas de organização modular na Área de Trabalho do Windows (`DESAFIO-ESMY-INFRAESTRUTURA-CLOUD`).
- Os agentes de IA (**Mentor** e **Revisor**) estão configurados para auxiliar no processo iterativo de tomada de decisão e aprendizado.
- Nenhum recurso de infraestrutura foi provisionado na AWS ainda (fase de planejamento e arquitetura).

## 4. Tecnologias Envolvidas
- **Cloud Provider:** Amazon Web Services (AWS)
- **Orquestração:** Kubernetes (Amazon EKS)
- **Infraestrutura como Código (IaC):** Terraform
- **Containerização:** Docker, Apache Tomcat, Java
- **Banco de Dados:** PostgreSQL (Amazon RDS ou PostgreSQL em instância dedicada)
- **Monitoramento:** Prometheus, Grafana
- **CI/CD:** GitHub Actions
- **Controle de Versão:** Git / GitHub

## 5. Entregas Esperadas
1. Documentação de Arquitetura e Diagramas.
2. Módulos e configurações Terraform para a infraestrutura base (VPC, EKS, banco de dados, rede).
3. Manifests Kubernetes (Deployment, Service, ConfigMap, Secrets, Probes) para a aplicação Java/Tomcat.
4. Configurações e diretrizes de monitoramento (Prometheus/Grafana).
5. Documentação de aplicação e guia de execução para testes.
6. Relato de utilização de Inteligência Artificial durante o desafio.

## 6. Limitações do Desafio
- Não há exigência de criação de conta AWS real ou deploy em produção.
- Não é necessário desenvolver a aplicação Java do zero.
- Prazo sugerido de 4 horas para a execução e entrega.
- Foco em clareza, organização, tomada de decisão consciente e capacidade de defesa técnica na entrevista.

## 7. Organização do Repositório
- `.ai/` — Contexto, regras e agentes de IA.
- `arquitetura/` — Documentação arquitetural e diagramas.
- `infraestrutura/` — Código Terraform (módulos e ambientes).
- `kubernetes/` — Manifests de orquestração K8s.
- `pipelines/` — Automações GitHub Actions.
- `monitoramento/` — Dashboards e configurações Prometheus/Grafana.
- `scripts/` — Scripts auxiliares de automação e validação.
- `documentacao/` — Guia de uso, pré-requisitos e decisões técnicas.
- `uso-ia/` — Registros de prompts, relatórios e uso de IA.

## 8. Metodologia de Desenvolvimento
O projeto é executado em 10 etapas sequenciais, com validação e discussão em cada etapa junto ao Mentor e Revisor de IA:
1. Organização inicial (Atual)
2. Estudo e definição da arquitetura
3. Desenvolvimento da infraestrutura Terraform
4. Desenvolvimento dos manifests Kubernetes
5. Integração com GitHub Actions
6. Monitoramento com Prometheus e Grafana
7. Scripts auxiliares
8. Documentação de aplicação
9. Relato de utilização da IA
10. Revisão final do repositório

## 9. Decisões Arquiteturais Já Tomadas
- Uso de Amazon EKS para gerenciar os containers Kubernetes.
- Uso de Terraform para provisionamento declarativo da infraestrutura AWS.
- Uso de Prometheus e Grafana para observabilidade.

## 10. Decisões Pendentes (Para Discussão)
- Topologia exata de rede da VPC (quantidade de sub-redes públicas e privadas, NAT Gateways).
- Forma de provisionamento do banco de dados PostgreSQL (Amazon RDS vs PostgreSQL em container/EKS para ambiente de homologação).
- Estratégia de gerenciamento de secrets no Kubernetes.
