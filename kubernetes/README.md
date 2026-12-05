# Kubernetes

Este diretório contém os manifests Kubernetes de referência para executar a aplicação Java no Apache Tomcat dentro do Amazon EKS, no namespace `homologacao`.

## Organização

- `manifests/namespace.yaml`: cria o namespace do ambiente de homologação.
- `manifests/configmap.yaml`: concentra configurações não sensíveis, incluindo o endpoint privado do RDS como placeholder.
- `manifests/secret.example.yaml`: exemplo de Secret para usuário e senha do banco, sem credenciais reais.
- `manifests/deployment.yaml`: executa duas réplicas da aplicação e consome o ConfigMap e o Secret.
- `manifests/service.yaml`: expõe a aplicação internamente como `ClusterIP`.
- `manifests/ingress.yaml`: solicita um Application Load Balancer por meio do AWS Load Balancer Controller.

## Limitações e pré-requisitos

- A imagem `tomcat:9.0-jdk11-openjdk-slim` é apenas demonstrativa. Deve ser substituída pela imagem da API publicada no Amazon ECR.
- `DB_HOST` e `DB_NAME` no ConfigMap são placeholders. Antes da aplicação, informe o endpoint DNS privado e o nome reais do Amazon RDS PostgreSQL.
- O `Secret` é somente um modelo. Não armazene credenciais reais no repositório; a integração com AWS Secrets Manager é uma proposta para etapa posterior, não uma funcionalidade implementada nestes manifests.
- Os endpoints `/` das probes e do health check do ALB são exemplos. Devem ser substituídos pelos endpoints reais de liveness/readiness quando a API estiver disponível.
- O `ingress.yaml` pressupõe que o AWS Load Balancer Controller esteja instalado no EKS e tenha as permissões IAM necessárias. A instalação do controller e a configuração de IAM pertencem à etapa de infraestrutura e não estão implementadas aqui.

## Validação local

A validação sintática pode ser feita sem aplicar recursos:

```bash
kubectl apply --dry-run=client -f manifests/
```

Se disponível, também é possível validar os schemas com `kubeconform`:

```bash
kubeconform -strict -summary manifests/*.yaml
```
