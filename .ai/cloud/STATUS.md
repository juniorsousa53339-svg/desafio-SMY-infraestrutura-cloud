# Estado Atual do Projeto

## Última atualização

05/12/2026

## Repositório

- Repositório local oficial: `C:\Users\Luciano Junior\Desktop\DESAFIO-ESMY-INFRAESTRUTURA-CLOUD`
- Repositório remoto: `https://github.com/juniorsousa53339-svg/desafio-SMY-infraestrutura-cloud.git`
- Branch de trabalho atual: `master`

## Etapa atual

**Etapa 1 — Organização inicial**, concluída. O projeto está pronto para iniciar a **Etapa 2 — Estudo e definição da arquitetura**, após alinhamento com o usuário.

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

- Definição final da arquitetura AWS.
- Decisão sobre VPC, sub-redes, zonas de disponibilidade e NAT Gateway.
- Decisão sobre Amazon RDS PostgreSQL ou outra alternativa.
- Código Terraform funcional.
- Revisão final dos manifests Kubernetes com informações reais disponíveis.
- Workflows funcionais do GitHub Actions.
- Configuração completa de Prometheus e Grafana.
- Guia final de aplicação e validação.
- Relato final detalhado de utilização da IA.
- Revisão final do repositório.

## Decisões já confirmadas

- A solução será apenas proposta/documentada; não haverá deploy real obrigatório.
- Não será desenvolvida uma API Java do zero.
- EKS, Terraform, Kubernetes, PostgreSQL, Prometheus e Grafana fazem parte do escopo técnico.
- A implementação será feita por etapas, com explicações e participação do usuário.
- Nenhum commit ou push deve ser feito sem autorização explícita do usuário.

## Próximo passo recomendado

Discutir a arquitetura da homologação com o usuário e o Mentor antes de criar Terraform. Começar pela topologia da VPC e comparar as alternativas de rede e banco de dados.
