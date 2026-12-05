# Estado Atual do Projeto

## Última atualização

05/12/2026

## Repositório

- Repositório local oficial: `C:\Users\Luciano Junior\Desktop\DESAFIO-ESMY-INFRAESTRUTURA-CLOUD`
- Repositório remoto: `https://github.com/juniorsousa53339-svg/desafio-SMY-infraestrutura-cloud.git`
- Branch de trabalho atual: `master`

## Etapa atual

**Etapa 10 — Revisão final do repositório**, em andamento. A infraestrutura Terraform, os manifests Kubernetes, as propostas de CI/CD, o monitoramento, o guia de aplicação e o relato de uso de IA foram concluídos.

## O que já foi feito

- Pasta oficial criada na Área de Trabalho, separada do projeto Java do IntelliJ.
- Repositório Git local inicializado e conectado ao GitHub.
- Estrutura de diretórios criada para arquitetura, infraestrutura, Kubernetes, pipelines, monitoramento, scripts, documentação e uso de IA.
- `CLAUDE.md` criado com instruções persistentes para novas sessões de IA.
- `.ai/cloud/CLOUD.md` criado com o contexto geral do desafio.
- `.ai/cloud/RULES.md` criado com as regras de colaboração.
- Agentes Mentor e Revisor definidos em `.ai/cloud/agents/`.
- READMEs iniciais criados nos pacotes do projeto.
- Manifests Kubernetes iniciais criados como base de estudo e sujeitos a revisão.
- Primeiro commit da estrutura inicial enviado ao GitHub.

## O que ainda não foi feito

- Apenas a revisão final integrada e o comando opcional de commit pelo usuário.
- Workflows funcionais do GitHub Actions.
- Configuração completa de Prometheus e Grafana.
- Guia final de aplicação e validação.
- Relato final detalhado de utilização da IA.
- Revisão final do repositório.

## Decisões já confirmadas

- A solução será apenas proposta/documentada; não haverá deploy real obrigatório.
- Não será desenvolvida uma API Java do zero.
- A API será executada em Pods no Amazon EKS.
- A entrada externa será feita por Application Load Balancer e Ingress.
- Os nós do EKS ficarão em sub-redes privadas dentro de uma VPC com duas Availability Zones.
- O banco será Amazon RDS PostgreSQL em sub-redes privadas.
- A homologação usará uma NAT Gateway e RDS Single-AZ para reduzir custos.
- ECR será usado para armazenar a imagem da aplicação.
- GitHub Actions será usado no fluxo de entrega.
- Prometheus e Grafana serão executados no EKS.
- Terraform, Kubernetes, PostgreSQL, Prometheus e Grafana fazem parte do escopo técnico.
- A implementação será feita por etapas, com explicações e participação do usuário.
- Nenhum commit ou push deve ser feito sem autorização explícita do usuário.

## Próximo passo recomendado

Revisar o repositório completo e efetuar os commits finais conforme autorização do usuário.
