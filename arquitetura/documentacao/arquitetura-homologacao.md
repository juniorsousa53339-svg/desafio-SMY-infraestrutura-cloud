# Arquitetura de homologação

## Objetivo

Propor uma infraestrutura AWS para executar uma API Java/Tomcat em Kubernetes, com PostgreSQL, entrega automatizada e monitoramento.

A solução é uma proposta de homologação. Nenhum recurso AWS será criado neste momento.

## Visão geral

```text
Usuário
   |
   v
Application Load Balancer
   |
   v
Amazon EKS
   |
   ├── Pods da API Java/Tomcat
   ├── Prometheus
   └── Grafana
   |
   v
Amazon RDS PostgreSQL
```

Fluxo de entrega:

```text
GitHub -> GitHub Actions -> Amazon ECR -> Amazon EKS
```

## Rede

A solução utiliza uma VPC com duas Availability Zones:

- sub-redes públicas para o Application Load Balancer;
- sub-redes privadas para os nós do EKS e o RDS;
- Internet Gateway para o acesso externo ao Load Balancer;
- uma NAT Gateway para a saída dos recursos privados.

A escolha de uma NAT Gateway reduz o custo da homologação. Em produção, seria possível usar uma por Availability Zone para aumentar a disponibilidade.

## Computação e aplicação

O Amazon EKS será usado com um Managed Node Group baseado em instâncias EC2. Os nós ficarão em sub-redes privadas.

A API será executada em Pods gerenciados por um Deployment Kubernetes. O acesso externo passará pelo Application Load Balancer, usando o AWS Load Balancer Controller e um Ingress.

O Horizontal Pod Autoscaler poderá aumentar ou reduzir a quantidade de Pods conforme o uso de CPU ou memória. O Managed Node Group poderá ajustar a quantidade de nós quando o cluster precisar de mais capacidade.

## Banco de dados

O PostgreSQL será executado no Amazon RDS, em sub-redes privadas e sem acesso público.

O Security Group do banco permitirá conexões somente da aplicação no EKS, na porta padrão do PostgreSQL. Para homologação, a proposta considera RDS Single-AZ, com possibilidade de evolução para Multi-AZ em produção.

## Imagens e entrega

O Amazon ECR armazenará a imagem da API. O GitHub Actions será responsável por validar os arquivos, construir a imagem e publicá-la no ECR. Depois, o Deployment do EKS poderá utilizar a nova versão.

Como a aplicação real não foi fornecida, uma imagem Tomcat poderá ser usada apenas como representação da aplicação.

## Segurança

- aplicação e banco em sub-redes privadas;
- RDS sem exposição pública;
- Security Groups restringindo o tráfego entre ALB, EKS e RDS;
- IAM com permissões mínimas necessárias;
- credenciais fora do código e dos manifests versionados;
- uso de Secrets Manager ou mecanismo equivalente para os segredos.

## Monitoramento

Prometheus e Grafana serão executados no EKS. O Prometheus coletará métricas do cluster e da aplicação, e o Grafana exibirá essas informações em dashboards.

Essa opção atende ao escopo do desafio sem adicionar serviços gerenciados de observabilidade. Em uma evolução, seria possível avaliar os serviços gerenciados da AWS.

## Limitações e evolução

A arquitetura foi dimensionada para homologação e prioriza custo e simplicidade. Por isso, não inclui, nesta primeira proposta:

- RDS Multi-AZ;
- uma NAT Gateway por Availability Zone;
- WAF;
- múltiplos clusters;
- Service Mesh;
- observabilidade gerenciada.

Esses itens podem ser avaliados em um ambiente de produção conforme os requisitos de disponibilidade, segurança e custo.
