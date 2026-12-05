# Proposta de pipelines

## Arquivos

- `github-actions/workflows/validacao.yml`: validação de Terraform e manifests Kubernetes.
- `github-actions/workflows/publicar-ecr.yml`: build e publicação manual no ECR via OIDC.
- `github-actions/Dockerfile.exemplo`: imagem Tomcat representativa, sem a API Java real.

## Ativação

O GitHub Actions só reconhece workflows em `.github/workflows/`. Como esta etapa permite alterações apenas em `pipelines/` e `monitoramento/`, os YAMLs são templates e não foram ativados no repositório. Uma etapa posterior poderá copiá-los para `.github/workflows/` após revisão.

## Validação

`validacao.yml` roda em pull requests e pushes para `main`/`master`. Ele configura Terraform, executa `terraform fmt -check`, `terraform init -backend=false`, `terraform validate` e valida os manifests offline com `kubeconform`. Não acessa AWS nem requer credenciais.

## Publicação

`publicar-ecr.yml` exige execução manual, a confirmação `PUBLICAR` e aprovação do environment protegido `homologacao`. Usa OIDC com o secret `AWS_ROLE_TO_ASSUME`; `AWS_REGION` e `ECR_REPOSITORY` são variáveis do GitHub. Não há access keys, tokens ou nomes reais de conta/ECR no arquivo.

## Limitações

Os workflows não foram executados. A publicação requer uma role IAM confiando no OIDC do GitHub, um ECR existente e as variáveis configuradas. O build usa somente uma imagem exemplo.
