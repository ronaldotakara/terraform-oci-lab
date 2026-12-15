# Terraform OCI Lab

> **English summary:** A reproducible Oracle Cloud Infrastructure network lab built with Terraform. It creates a VCN, public and private subnets, an internet gateway, routing and a restrictive security list without provisioning paid compute resources.

Laboratório de rede em Oracle Cloud Infrastructure criado com Terraform para estudo, portfólio e demonstração de infraestrutura como código.

## O que este laboratório cria

- VCN `10.40.0.0/16`;
- subnet pública `10.40.1.0/24`;
- subnet privada `10.40.2.0/24`;
- internet gateway;
- route table pública;
- security list com SSH restrito ao IP do operador e HTTP/HTTPS para demonstrações;
- tags de projeto, ambiente e gerenciamento.

Nenhuma instância é criada nesta primeira etapa, reduzindo risco de custo inesperado.

## Pré-requisitos

- Terraform 1.6 ou superior;
- conta OCI de laboratório;
- usuário ou grupo com permissão para gerenciar rede no compartimento escolhido;
- chave de API OCI configurada localmente;
- compartimento dedicado ao laboratório.

Nunca use credencial, compartimento ou dado de cliente neste projeto público.

## Como usar

Copie o exemplo de variáveis:

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

Edite `terraform.tfvars` localmente. Esse arquivo está no `.gitignore` e não deve ser commitado.

Depois execute:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan
```

Revise o plano antes de aplicar:

```powershell
terraform apply
```

Para remover o laboratório:

```powershell
terraform destroy
```

## Segurança

- `terraform.tfvars`, estado, chaves e arquivos `.pem` ficam fora do Git.
- SSH não é liberado para `0.0.0.0/0`.
- A subnet privada não permite IP público nas VNICs.
- Toda alteração deve passar por `terraform plan` e revisão humana.

## Próximos passos

1. Adicionar NAT Gateway e Service Gateway para a subnet privada.
2. Criar uma instância Always Free ou de baixo custo, se disponível na região.
3. Adicionar Load Balancer e WAF em ambiente de demonstração.
4. Separar o código em módulos reutilizáveis.
5. Adicionar validação automática com GitHub Actions.
6. Documentar custo, destruição e lições aprendidas.
