# Lab 01 — Provisionamento de EC2 com Terraform

[Acessar demonstracao interativa - GitHub Pages](https://joceschneider.github.io/lab-01-ec2-terraform/)

## Visão geral da versão aprimorada

Projeto prático de infraestrutura como código utilizando
Amazon EC2, Terraform, Linux e GitHub Actions.

O laboratório original foi provisionado, testado via SSH
e destruído com sucesso no ambiente AWS/Vocareum.

A versão aprimorada foi validada localmente, sem realizar
um novo provisionamento na AWS.

## Arquitetura da solução

![Arquitetura EC2 com Terraform](arquitetura/arquitetura-ec2-terraform.svg)

O projeto utiliza a VPC padrão e uma sub-rede padrão
preexistente na conta AWS. Esses recursos não são
criados pelo Terraform deste laboratório.

A instância utiliza um Security Group dedicado,
com acesso SSH restrito ao IPv4 autorizado /32,
IMDSv2 obrigatório e armazenamento criptografado.

## Competências desenvolvidas e aplicação prática

| Competência | Aplicação prática |
|---|---|
| Cloud Computing | Provisionamento de instâncias Amazon EC2 |
| Linux | Administração e validação do Ubuntu Server |
| Terraform | Gerenciamento do ciclo de vida da infraestrutura |
| IaC | Infraestrutura declarativa e reproduzível |
| AWS CLI | Interação com o ambiente AWS |
| Redes | VPC, sub-redes e endereçamento IPv4 |
| Segurança | Security Groups e menor privilégio |
| SSH | Autenticação utilizando pares de chaves |
| IMDSv2 | Proteção dos metadados da instância |
| Criptografia | Proteção do volume Amazon EBS |
| Git e GitHub | Versionamento e rastreabilidade |
| CI | Validação automatizada do Terraform |
| FinOps | Remoção de recursos após os testes |
| Portabilidade | Parametrização e lock file multiplataforma |
| DevSecOps | Validação de entradas e proteção de credenciais |

## Melhorias da versão atual

- Par de chaves EC2 parametrizado.
- Validação obrigatória de endereço IPv4 /32 para SSH.
- Arquivo terraform.tfvars.example sem dados reais.
- IMDSv2 obrigatório.
- Volume EBS gp3 criptografado.
- Lock file compatível com macOS ARM64 e Linux AMD64.
- Terraform 1.16.5 e provider AWS 6.72.0.

## Pré-requisitos para reprodução

- Conta AWS autorizada.
- Credenciais configuradas localmente, fora do Git.
- Terraform instalado.
- VPC padrão e sub-rede pública padrão funcional.
- Par de chaves EC2 existente na região selecionada.
- Endereço IPv4 público autorizado para acesso SSH.

Copie o arquivo de exemplo:

    cp terraform.tfvars.example terraform.tfvars

Ajuste os valores de ssh_cidr e key_name antes de utilizar
o projeto. Não versione o arquivo terraform.tfvars.

## Validação da versão aprimorada

| Verificação | Resultado |
|---|---|
| terraform fmt | Sucesso |
| Lock file multiplataforma | Sucesso |
| terraform init -backend=false -lockfile=readonly | Sucesso |
| terraform validate | Sucesso |
| Novo provisionamento AWS | Não realizado |

## Custos e responsabilidade

A execução de terraform apply pode gerar custos na AWS.

A integração contínua utiliza apenas comandos de
formatação, inicialização e validação.

Nenhum recurso AWS é provisionado pelo pipeline.

Após uma implantação de estudo, execute o cleanup
e verifique se todos os recursos foram removidos.

## Objetivo

Provisionar uma instância Amazon EC2 com Ubuntu
utilizando Terraform, validar o acesso remoto via
SSH e destruir os recursos ao finalizar os testes.

Laboratório realizado durante os estudos na
Escola da Nuvem, utilizando AWS/Vocareum.

## Tecnologias utilizadas

- AWS EC2
- Ubuntu Server 26.04 LTS
- Terraform
- AWS CLI
- Linux
- SSH
- Git e GitHub
- GitHub Actions

## Infraestrutura

| Recurso | Configuração |
|---|---|
| Instância | vm-lab |
| Sistema operacional | Ubuntu 26.04.1 LTS |
| Tipo EC2 | t3.micro |
| Região | us-west-2 |
| Armazenamento | 8 GiB, gp3, criptografado |
| Rede | VPC padrão |
| Acesso remoto | SSH, porta 22 |
| Segurança | SSH restrito ao IP autorizado |
| Par de chaves | vockey |

## Arquivos Terraform

- main.tf — Infraestrutura AWS e regras de rede
- variables.tf — Variáveis de configuração
- outputs.tf — Informações da instância
- versions.tf — Versões do Terraform e provider
- .terraform.lock.hcl — Dependências selecionadas

## Etapas realizadas

- [x] Preparação do ambiente macOS
- [x] Criação do repositório Git local
- [x] Configuração do .gitignore
- [x] Criação dos arquivos Terraform
- [x] Inicialização com terraform init
- [x] Validação com terraform validate
- [x] Autenticação temporária AWS/Vocareum
- [x] Consulta à VPC e à AMI Ubuntu
- [x] Configuração do Security Group
- [x] Planejamento com terraform plan
- [x] Provisionamento com terraform apply
- [x] Conexão SSH com chave privada
- [x] Validação do sistema operacional
- [x] Destruição com terraform destroy
- [x] Verificação do estado final da EC2
- [x] Validação automática com GitHub Actions

## Provisionamento

Comandos utilizados:

```bash
terraform fmt -recursive
terraform init
terraform validate
terraform plan
terraform apply
```

Resultado obtido:

```text
Apply complete!
Resources: 4 added, 0 changed, 0 destroyed.
```

Foram criados:

1. Instância Amazon EC2.
2. Security Group.
3. Regra de entrada SSH.
4. Regra de saída da rede.

## Validação via SSH

Após o provisionamento, foi realizada uma
conexão SSH utilizando o usuário ubuntu e
a chave privada fornecida pelo laboratório.

Comandos executados na instância:

```bash
whoami
hostname
cat /etc/os-release
uname -m
lsblk
```

Resultados confirmados:

- Usuário: ubuntu
- Sistema: Ubuntu Server 26.04.1 LTS
- Arquitetura: x86_64
- Disco: 8 GiB

## Destruição da infraestrutura

Após os testes, os recursos foram removidos:

```bash
terraform plan -destroy
terraform destroy
terraform state list
```

Resultado:

```text
Destroy complete! Resources: 4 destroyed.
```

A lista de recursos gerenciados pelo Terraform
ficou vazia, e a instância AWS foi confirmada
no estado terminated.

## Gerenciamento de dependências

O arquivo .terraform.lock.hcl registra as
versões e os hashes dos providers selecionados.

Neste laboratório foi utilizado o provider
AWS 6.72.0.

O arquivo .terraform.lock.hcl deve ser
versionado no GitHub, junto com o código.

Não devem ser publicados:

- terraform.tfstate e seus backups
- Diretório .terraform/
- Credenciais AWS
- Chaves privadas SSH
- Senhas ou tokens
- Arquivos com dados sensíveis

## Segurança

O ambiente AWS foi acessado utilizando
credenciais temporárias do Vocareum.

As credenciais e a chave SSH foram armazenadas
fora do repositório Git.

A regra de acesso SSH permitia a conexão
somente a partir de um endereço IPv4 /32
autorizado.

### Cloud Security e boas práticas de DevSecOps

A infraestrutura contempla diferentes camadas de segurança,
aplicando boas práticas de proteção de recursos, controle
de acesso e gerenciamento de informações sensíveis.

| Recurso | O que protege |
|---|---|
| Security Group | Controla o tráfego de rede da instância. |
| IPv4 /32 | Restringe o acesso SSH a um único endereço IPv4 autorizado. |
| Par de chaves SSH | Autenticação segura de acesso ao servidor. |
| IMDSv2 | Protege o acesso aos metadados da instância por meio de tokens de sessão. |
| EBS criptografado | Protege os dados armazenados no volume. |
| AWS KMS | Gerenciamento das chaves utilizadas na criptografia do EBS. |
| `.gitignore` | Reduz o risco de versionamento acidental de arquivos sensíveis. |
| GitHub Actions | Automatiza as verificações de formatação e validade do código Terraform. |
| Permissões mínimas no CI | Limita as permissões concedidas ao workflow. |
| Terraform Lock File | Preserva as versões selecionadas e os checksums dos providers. |

Essas configurações contribuem para a aplicação de boas
práticas de **Cloud Security**, **DevSecOps**, princípio
do menor privilégio e **Security by Design**.

O gitignore não substitui a auditoria de credenciais.
A validação estática do Terraform também não equivale
a uma análise completa de vulnerabilidades.

## Automação com GitHub Actions

O projeto possui uma pipeline de integração
contínua para executar:

1. terraform fmt -check
2. terraform init -backend=false
3. terraform validate

Essa pipeline não cria recursos AWS e
não utiliza credenciais do Vocareum.

### Primeira execução do GitHub Actions

A pipeline foi executada com sucesso em
10/11/2026, após o primeiro push para o GitHub.

- Status: completed
- Resultado: success
- Branch: main
- Validação de formatação: terraform fmt
- Inicialização: terraform init
- Validação da configuração: terraform validate

A execução original foi registrada no repositório privado da Escola da Nuvem.

### Validação da versão aprimorada — GitHub Actions

| Verificação | Resultado |
|---|---|
| CI privado | Sucesso |
| Commit privado | 124920b |
| Duração | 24 segundos |
| CI público | Sucesso |
| Commit público | f1c33f8 |
| Duração | 21 segundos |
| Branch | main |
| Novo provisionamento AWS | Não realizado |

![GitHub Actions aprovado](evidencias/01-github-actions-ci-lab01.png)

[Consultar GitHub Actions público](https://github.com/joceschneider/lab-01-ec2-terraform/actions)

A versão aprimorada foi validada localmente e nos
pipelines dos dois repositórios, sem novo provisionamento.

## Aprendizados

- Provisionamento de infraestrutura como código
- Utilização de variáveis e outputs Terraform
- Gerenciamento de dependências de providers
- Configuração de redes e Security Groups
- Acesso remoto seguro com SSH
- Administração básica de sistemas Linux
- Gerenciamento do ciclo de vida de recursos AWS
- Importância de destruir recursos de laboratório

## Evidências

Capturas de tela e registros dos testes
poderão ser adicionados ao diretório evidencias/.

Antes da publicação, os arquivos serão
revisados para evitar exposição de
credenciais e informações sensíveis.

---

## Revisao pratica - provisionamento manual

**Data:** 23/11/2026

### Objetivo

Recriar manualmente pelo Console AWS a instancia
EC2 estudada anteriormente com Terraform.

O objetivo foi revisar os conceitos de
computacao em nuvem, configuracao de rede,
seguranca e conexao remota via SSH.

### Configuracao utilizada

| Recurso | Configuracao |
|---|---|
| Plataforma | AWS / Vocareum |
| Regiao | us-west-2 (Oregon) |
| Nome | vm-lab |
| Sistema operacional | Ubuntu 26.04.1 LTS |
| Tipo | t3.micro |
| Par de chaves | kp-vm-lab |
| Acesso | SSH pelo Terminal do macOS |

### Etapas realizadas

- [x] Acessar o console AWS pelo Vocareum
- [x] Selecionar a AMI Ubuntu
- [x] Configurar a instancia EC2
- [x] Revisar o Security Group
- [x] Criar e baixar uma nova chave SSH
- [x] Executar chmod 400 na chave privada
- [x] Conectar ao Ubuntu pelo Terminal
- [x] Confirmar o funcionamento da instancia
- [x] Encerrar o ambiente AWS/Vocareum

### Seguranca - Security Groups

Na revisao manual, foi utilizada a configuracao
de entrada apresentada durante a aula, que
incluia a liberacao de todo o trafego IPv4
com origem 0.0.0.0/0 no grupo default.

Essa configuracao foi utilizada no contexto
didatico, para reproduzir o exercicio.

Entretanto, permitir todo o trafego de entrada
a partir da internet aumenta a superficie de
exposicao da infraestrutura.

Em ambientes profissionais, deve-se aplicar
o principio do menor privilegio, permitindo
somente os protocolos, portas e enderecos
necessarios para cada recurso.

No laboratorio Terraform, foi utilizada uma
abordagem mais restritiva:

- Protocolo: TCP
- Porta: 22 (SSH)
- Origem: endereco IPv4 autorizado /32

Referencia:
https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/creating-security-group.html

### Validacao SSH

A conexao foi realizada utilizando a chave
privada criada no laboratorio.

Exemplo do comando:

```bash
chmod 400 kp-vm-lab.pem

ssh -i kp-vm-lab.pem ubuntu@<DNS_PUBLICO_EC2>
```

O acesso ao Ubuntu 26.04.1 LTS foi realizado
com sucesso.

Posteriormente, a conexao foi encerrada
com a mensagem Broken pipe, sem invalidar
a autenticacao SSH anteriormente realizada.

### Comparacao - Console AWS e Terraform

| Console AWS | Terraform |
|---|---|
| Criacao manual da EC2 | Recurso aws_instance |
| Escolha da imagem | Data source aws_ami |
| Configuracao da rede | Recursos e data sources AWS |
| Security Group pela interface | Security Group definido em codigo |
| Chave SSH selecionada | Atributo key_name |
| Exclusao pelo console | terraform destroy |

### Aprendizados da revisao

- Diferenca entre provisionamento manual e IaC
- Importancia das regras de Security Groups
- Funcionamento da autenticacao SSH
- Utilizacao de chaves privadas no Linux/macOS
- Relacao entre console AWS e recursos Terraform
- Importancia do controle de acesso a infraestrutura

### Observacoes

Esta instancia foi criada manualmente e nao
faz parte do estado Terraform do projeto.

A exclusao deve ser realizada pelo console AWS.

Nenhuma chave privada, credencial AWS ou
arquivo de estado deve ser publicado no GitHub.
