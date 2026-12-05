# Prompt — Segurança em CI/CD (OIDC)

## Categoria
Segurança e Boas Práticas / CI/CD

## Objetivo
Criar um workflow seguro no GitHub Actions para build e publicação de imagens no ECR sem utilizar chaves de acesso estáticas de longa duração.

## Contexto Fornecido
- Repositório Amazon ECR criado via Terraform.
- Necessidade de autenticação na AWS pelo GitHub Actions.

## Restrições
- Proibido o uso de `AWS_ACCESS_KEY_ID` e `AWS_SECRET_ACCESS_KEY` fixos nos arquivos YAML.

## Prompt Utilizado (Exemplo Real)
> "Elabore um workflow do GitHub Actions para construir uma imagem de exemplo e publicá-la no Amazon ECR utilizando autenticação via OpenID Connect (OIDC) com a AWS, garantindo que o deploy seja manual e protegido por aprovação de ambiente."

## Resultado Esperado
- Workflow `publicar-ecr.yml` utilizando `aws-actions/configure-aws-credentials@v4` com `role-to-assume` e restrição de permissão por token OIDC.
