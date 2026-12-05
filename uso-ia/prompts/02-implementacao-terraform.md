# Prompt — Implementação Modular em Terraform

## Categoria
Implementação de Infraestrutura / IaC

## Objetivo
Criar os recursos base da VPC e do Amazon EKS utilizando módulos oficiais do Terraform de forma segura e limpa.

## Contexto Fornecido
- Estrutura de diretórios `infraestrutura/terraform/environments/homologacao/`.
- Uso do módulo `terraform-aws-modules/vpc/aws` e `terraform-aws-modules/eks/aws`.

## Restrições
- Não executar comandos de aplicação (`terraform apply`) automaticamente.
- Não incluir chaves estáticas ou credenciais no código.

## Prompt Utilizado (Exemplo Real)
> "Escreva o código Terraform para provisionar um cluster Amazon EKS com Managed Node Group baseado em instâncias t3.medium utilizando as sub-redes privadas da nossa VPC. Inclua variáveis para versão do Kubernetes e limites de nós, garantindo que o código seja modular e fácil de explicar em uma entrevista."

## Resultado Esperado
- Arquivos `main.tf`, `variables.tf` e `outputs.tf` configurados com os parâmetros do EKS e node groups.
