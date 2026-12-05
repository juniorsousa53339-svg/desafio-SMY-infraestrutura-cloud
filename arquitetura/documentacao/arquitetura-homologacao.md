# Arquitetura de Homologação — API Java/Tomcat no Amazon EKS

## 1. Visão Geral

Esta documentação descreve a arquitetura proposta para o ambiente de homologação da aplicação Java/Tomcat na AWS, atendendo aos requisitos técnicos do desafio da Sym. 

A solução foi desenhada para ser **simples, segura, escalável e de baixo custo**, ideal para validação e testes antes de um ambiente produtivo.

---

## 2. Componentes e Decisões Arquiteturais

### A. Rede (VPC e Conectividade)
- **VPC Dedicada (`10.0.0.0/16`):** Isolamento completo dos recursos da aplicação.
- **Duas Availability Zones (AZ A e AZ B):** Garante redundância e distribuição de carga.
- **Sub-redes Públicas:** Hospedam o **Application Load Balancer (ALB)** e a **NAT Gateway**.
- **Sub-redes Privadas:** Hospedam os nós do EKS (instâncias EC2), os Pods da aplicação e o banco de dados. Nenhum recurso computacional ou de dados possui IP público.
- **NAT Gateway Única (AZ A):** Escolha de custo otimizado para homologação. Permite saída controlada para a internet sem o custo de uma NAT Gateway por zona.
- **Internet Gateway:** Ponto de entrada do tráfego externo para o ALB.

### B. Computação e Orquestração (Amazon EKS)
- **Amazon EKS:** Plano de controle gerenciado pela AWS.
- **Managed Node Group:** Instâncias EC2 distribuídas nas sub-redes privadas das duas AZs.
- **Pods da API Java/Tomcat:** Executam a aplicação conteinerizada, gerenciados por um `Deployment` Kubernetes.
- **Ingress e Service Kubernetes:** O ALB recebe o tráfego externo e o repassa para o Ingress e os Services internos, que direcionam os pacotes aos Pods.

### C. Persistência (Amazon RDS PostgreSQL)
- **Amazon RDS PostgreSQL:** Banco de dados relacional gerenciado.
- **DB Subnet Group (2 AZs):** Estrutura de rede preparada para alta disponibilidade.
- **Instância Single-AZ:** Configurada em apenas uma zona para reduzir custos no ambiente de homologação.
- **Segurança:** O banco não possui acesso público e aceita conexões na porta `5432` exclusivamente a partir do Security Group da aplicação.

### D. Entrega Contínua (CI/CD) e Infraestrutura como Código (IaC)
- **Terraform:** Responsável pelo provisionamento declarativo de toda a infraestrutura AWS.
- **GitHub e GitHub Actions:** Pipeline de integração e entrega contínua que valida o código, realiza o build da imagem Docker, publica no **Amazon ECR** e atualiza o cluster EKS.

### E. Observabilidade
- **Prometheus e Grafana:** Executados dentro do próprio cluster EKS (namespace `monitoring`). O Prometheus coleta métricas de saúde e desempenho dos Pods e nós, enquanto o Grafana fornece os dashboards de visualização.

### F. Escalabilidade e Segurança
- **HPA (Horizontal Pod Autoscaler):** Ajusta o número de Pods da API com base no consumo de CPU ou memória.
- **Cluster Autoscaler:** Ajusta a quantidade de instâncias EC2 no Managed Node Group caso o cluster precise de mais capacidade.
- **IAM e Secrets Manager:** Gerenciamento de permissões com o menor privilégio necessário (IAM Roles para workloads) e separação de credenciais sensíveis fora do código-fonte.

---

## 3. Por que esta é uma boa arquitetura?

1. **Aderência Total ao Desafio:** Utiliza exatamente as tecnologias exigidas (Kubernetes/EKS, Terraform, PostgreSQL, ECR, GitHub Actions, Prometheus e Grafana).
2. **Segurança por Padrão:** Separação estrita entre redes públicas e privadas, uso de Security Groups restritivos e ausência de exposição direta do banco de dados ou dos nós da aplicação.
3. **Custo Otimizado para Homologação:** Uso de uma única NAT Gateway e RDS Single-AZ, evitando os custos elevados de redundância total de produção, sem perder a capacidade técnica de demonstração.
4. **Escalabilidade Nativa:** Separa a escala da aplicação (HPA) da escala da infraestrutura (Cluster Autoscaler), aproveitando os recursos do Kubernetes.
5. **Facilidade de Defesa Técnica:** O fluxo é linear e simples de explicar em uma entrevista, separando claramente o tráfego da aplicação, a entrega contínua, a infraestrutura e o monitoramento.
