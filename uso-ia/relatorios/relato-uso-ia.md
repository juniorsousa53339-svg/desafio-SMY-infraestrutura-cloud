# Relato Aprofundado de Utilização de Inteligência Artificial

Este documento detalha o processo de engenharia e colaboração com Inteligência Artificial adotado no desenvolvimento deste desafio de infraestrutura cloud para a **Sym**. O objetivo é demonstrar uma utilização madura, estruturada e consciente de LLMs, agentes especializados e roteamento de modelos.

---

## 1. OmniRoute e Integração com LLMs

Durante o desenvolvimento deste projeto, utilizei o **OmniRoute** — uma ferramenta open source executada diretamente em meu ambiente local integrado ao **IntelliJ IDEA**. 

### Funcionamento e Capacidade
- **Roteamento de Modelos:** O OmniRoute atua como um hub central de roteamento, permitindo direcionar diferentes tarefas para os modelos de linguagem mais adequados (por exemplo, tarefas de raciocínio arquitetural a modelos de frontier, e tarefas de formatação e refatoração a modelos mais rápidos).
- **Capacidade de Contexto:** O ambiente dispõe de uma capacidade aproximada de utilização de até **1 bilhão de tokens** (conforme a cota e o tier configurados no ambiente de desenvolvimento). Esta capacidade não representa o consumo efetivo do projeto, mas sim a infraestrutura de tokens disponível para experimentação, geração de código e revisões profundas sem gargalos de contexto.
- **Ganho de Produtividade:** A distribuição de cargas entre diferentes LLMs garantiu que análises complexas de segurança de rede, módulos Terraform e manifests do Kubernetes fossem processadas mantendo rigor técnico e consistência sintática.

---

## 2. Arquitetura de Agentes de IA

Para evitar um fluxo linear e acrítico de "geração de código único", o projeto foi estruturado utilizando dois agentes especializados definidos no diretório `.ai/cloud/agents/`:

1. **Agente 1 — Mentor de Infraestrutura Cloud (`mentor.md`):**
   - *Papel:* Especialista sênior em arquitetura AWS, Kubernetes, Terraform e CI/CD.
   - *Função:* Orientar sobre conceitos (VPC, sub-redes, EKS, RDS), apresentar alternativas técnicas e explicar o "porquê" de cada escolha sem entregar código pronto sem explicação pedagógica.
2. **Agente 2 — Revisor de Arquitetura e Código (`revisor.md`):**
   - *Papel:* Revisor técnico rigoroso em segurança, qualidade e padrões de infraestrutura.
   - *Função:* Auditar códigos Terraform, manifests Kubernetes e configurações de segurança (como permissões excessivas no IAM e senhas em texto plano). O revisor opera sob a regra de **não modificar arquivos automaticamente**, estruturando achados em: *Problema, Motivo, Impacto, Sugestão e Prioridade*.

Essa divisão simula uma equipe real de engenharia de software, onde a IA assume papéis complementares de ensino e auditoria.

---

## 3. Engenharia de Prompts e Contexto

A pasta `uso-ia/prompts/` foi estruturada com exemplos reais de prompts aplicados durante o projeto, divididos por categorias operacionais:
- **Análise de Arquitetura (`01-analise-arquitetura.md`):** Focado em definir topologias de rede, VPC e dimensionamento de custos para homologação.
- **Implementação Terraform (`02-implementacao-terraform.md`):** Direcionado à criação modular de VPC, EKS, RDS e ECR.
- **Revisão de Código (`03-revisao-codigo.md`):** Focado na auditoria de segurança dos Security Groups e isolamento do banco.
- **Segurança em CI/CD (`04-seguranca-ci-cd.md`):** Focado na criação de workflows OIDC no GitHub Actions.

Cada prompt seguiu uma engenharia de contexto estrita: definição de objetivos, fornecimento de restrições de escopo (ex: proibição de recursos desnecessários como WAF ou multi-cluster) e expectativa de saídas auditáveis.

---

## 4. IA como Ferramenta de Produtividade

A inteligência artificial foi empregada para otimizar etapas que, em um cenário tradicional, exigiriam alto esforço braçal e pesquisa fragmentada:
- **Análise de Requisitos e Alternativas:** Comparação imediata entre RDS em StatefulSet vs. Amazon RDS gerenciado.
- **Elaboração de Documentação Técnica:** Conversão de decisões de arquitetura em ADRs (`arquitetura/documentacao/` e `documentacao/decisoes/`).
- **Geração e Ajuste de IaC e YAMLs:** Esboço de módulos Terraform e manifests Kubernetes (Deployment, Service, Ingress).
- **Proposta de CI/CD Seguro:** Estruturação de workflows com autenticação OIDC e Helm charts para Prometheus e Grafana.

---

## 5. Utilização Consciente e Supervisão Humana

O uso de IA neste projeto não substitui o julgamento técnico, mas atua como um acelerador de engenharia. O fluxo adotado garantiu que:
- Nenhuma sugestão de modelo fosse aceita cegamente.
- Todo código Terraform e manifesto Kubernetes fosse revisado quanto à compatibilidade com o escopo da Sym.
- Decisões de segurança (como restrição de portas no RDS e ausência de chaves estáticas no GitHub Actions) fossem validadas ativamente.
- A responsabilidade final pelas escolhas arquiteturais e pela defesa na entrevista permaneça integralmente sob minha supervisão.

---

## 6. Experiência Anterior (Hackathon do PagBank)

Esta abordagem estruturada com IA é fruto de aprendizados prévios, incluindo minha participação no **Hackathon do PagBank**, onde trabalhei com análise de dados, prototipação rápida e integração de modelos preditivos. Essa vivência prática permitiu transitar de um uso experimental de chatbots para um uso profissional e orientado a processos de engenharia de software neste projeto da Sym.
