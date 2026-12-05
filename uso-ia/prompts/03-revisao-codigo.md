# Prompt — Revisão de Código e Segurança

## Categoria
Revisão de Código / Auditoria

## Objetivo
Auditar manifests Kubernetes e códigos Terraform em busca de vulnerabilidades, como exposição pública de banco de dados ou senhas em texto plano.

## Contexto Fornecido
- Papel do Revisor definido em `.ai/cloud/agents/revisor.md`.
- Manifests de Deployment, Service e ConfigMap da aplicação.

## Restrições
- O revisor não deve alterar arquivos automaticamente; apenas apontar problemas no formato estruturado (Problema, Motivo, Impacto, Sugestão, Prioridade).

## Prompt Utilizado (Exemplo Real)
> "Atue como Revisor de Arquitetura e Código. Audite o nosso banco Amazon RDS configurado no Terraform e o ConfigMap do Kubernetes para garantir que o banco não esteja acessível publicamente e que nenhuma credencial esteja exposta no repositório."

## Resultado Esperado
- Confirmação de que `publicly_accessible = false`, uso de Security Groups restritos à porta 5432 e remoção de referências sensíveis dos manifests.
