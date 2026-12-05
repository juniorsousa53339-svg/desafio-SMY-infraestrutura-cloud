# Guia de Aplicação e Utilização do Repositório

Este documento orienta sobre os pré-requisitos, a inicialização da infraestrutura e a aplicação dos manifests no ambiente de homologação da Sym.

---

## 1. Pré-Requisitos

Para revisar ou executar os códigos deste repositório localmente, recomenda-se ter instalado:
- **Git** (para controle de versão)
- **Terraform** (versão `>= 1.6.0`)
- **AWS CLI** (para interação com a AWS)
- **Kubectl** e **Helm** (para gerenciamento do cluster EKS e monitoramento)

---

## 2. Inicialização da Infraestrutura (Terraform)

O código Terraform encontra-se em `infraestrutura/terraform/environments/homologacao/`. Nenhum recurso foi aplicado automaticamente na AWS.

Para simular o planejamento da infraestrutura localmente:

```bash
# 1. Acesse o diretório do ambiente
cd infraestrutura/terraform/environments/homologacao

# 2. Inicialize os provedores Terraform (sem backend remoto ativo para testes)
terraform init -backend=false

# 3. Valida a sintaxe dos arquivos
terraform validate

# 4. Crie um arquivo de variáveis locais baseado no exemplo
cp terraform.tfvars.example terraform.tfvars

# 5. Edite o arquivo terraform.tfvars informando uma senha segura para o banco RDS
# (Atenção: nunca versione o arquivo terraform.tfvars com credenciais reais)

# 6. Execute o planejamento para visualizar os recursos que seriam criados
terraform plan
```

---

## 3. Aplicação dos Manifests Kubernetes

Os manifests organizam a execução da aplicação e das ferramentas de suporte no cluster EKS:

```bash
# 1. Crie o namespace de homologação
kubectl apply -f kubernetes/manifests/namespace.yaml

# 2. Crie o ConfigMap e o Secret de exemplo
kubectl apply -f kubernetes/manifests/configmap.yaml
kubectl apply -f kubernetes/manifests/secret.example.yaml

# 3. Aplique o Deployment da API Java/Tomcat e o Service interno
kubectl apply -f kubernetes/manifests/deployment.yaml
kubectl apply -f kubernetes/manifests/service.yaml

# 4. Aplique o Ingress para integração com o Application Load Balancer
kubectl apply -f kubernetes/manifests/ingress.yaml
```

---

## 4. Monitoramento (Prometheus e Grafana)

A observabilidade pode ser provisionada via Helm utilizando as propostas de configuração localizadas em `monitoramento/`:

```bash
# Adicionar os repositórios Helm
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update

# Instalar o Prometheus no namespace de monitoramento
helm install prometheus prometheus-community/prometheus -f monitoramento/prometheus/values.yaml --create-namespace --namespace monitoramento

# Instalar o Grafana
helm install grafana grafana/grafana -f monitoramento/grafana/values.yaml --namespace monitoramento
```

---

## 5. Limitações e Escopo

- O ambiente foi desenhado e estruturado para **homologação**, priorizando custo otimizado (NAT Gateway única, RDS Single-AZ) em detrimento de redundância total de produção.
- Como o desafio não exigia contas AWS ativas ou o código-fonte proprietário da API da Sym, foram utilizados templates de exemplo (`tomcat:9.0-jdk11-openjdk-slim`) e variáveis de placeholder.
