# Proposta inicial de monitoramento

## Escopo

Prometheus e Grafana seriam instalados com Helm dentro do namespace `monitoramento` do EKS. Os arquivos desta pasta são uma proposta de homologação e não comprovam execução real.

- `prometheus/values.yaml`: retenção de 7 dias, volume persistente de 8 GiB, serviço `ClusterIP` e coleta das métricas internas do Prometheus.
- `grafana/values.yaml`: volume persistente de 2 GiB, serviço `ClusterIP` e datasource interno apontando para o Prometheus.
- `grafana/secret.example.yaml`: formato ilustrativo do Secret; não contém uma senha real.

## Instalação proposta

```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
kubectl create namespace monitoramento --dry-run=client -o yaml | kubectl apply -f -
helm upgrade --install prometheus prometheus-community/prometheus --namespace monitoramento --values monitoramento/prometheus/values.yaml
kubectl create secret generic grafana-admin --namespace monitoramento --from-literal=admin-user=admin --from-literal=admin-password='<definir-fora-do-repositorio>'
helm upgrade --install grafana grafana/grafana --namespace monitoramento --values monitoramento/grafana/values.yaml
```

O comando da senha é apenas um marcador: o valor real deverá ser fornecido por um mecanismo seguro e nunca versionado. Os serviços permanecem internos ao cluster; acesso temporário poderia ser feito por `kubectl port-forward`, ou uma exposição futura poderia usar Ingress protegido.

## Coleta da API

O endpoint real de métricas da API não foi fornecido. O job de scrape está apenas comentado em `prometheus/values.yaml`, aguardando o caminho, a porta e a forma de descoberta reais. Não foram criados dashboards complexos, exporters adicionais, alertas avançados ou observabilidade gerenciada.

## Dependências e limitações

A instalação depende de EKS acessível, Helm, permissões Kubernetes e uma StorageClass compatível. Helm e Terraform não estão instalados localmente; `kubectl` está disponível, mas a validação tentou consultar um API Server local indisponível e não foi concluída. Não houve deploy nem instalação real.
