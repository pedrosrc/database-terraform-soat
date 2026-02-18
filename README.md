# Tech Challenge - Fase 3: Infraestrutura de Banco de Dados (Terraform)

Este repositório compõe a entrega da **Fase 3** do Pós-Tech SOAT. Ele é responsável exclusivamente pelo provisionamento da infraestrutura do **Banco de Dados Gerenciado (PostgreSQL)** na AWS, utilizando **Terraform**.

Conforme solicitado no desafio, a infraestrutura de banco de dados foi segregada em um repositório próprio para garantir segurança, evitar conflitos de estado e facilitar a gestão do ciclo de vida dos dados

## 🏗 Arquitetura

Este projeto provisiona uma instância **RDS (Relational Database Service)** com a engine **PostgreSQL**. Devido às restrições do ambiente **AWS Academy**, a infraestrutura utiliza a VPC Padrão (Default VPC) e Security Groups configurados para permitir a comunicação.

```mermaid
graph TD
    User[Aplicação / Desenvolvedor] -->|Port 5432| SG[Security Group]
    subgraph AWS Cloud [AWS Academy - us-east-1]
        subgraph VPC [Default VPC]
            SG --> RDS[(Amazon RDS PostgreSQL)]
        end
    end
```

### 📂 Estrutura do Projeto
```
├── .github/workflows   # Pipelines de CI/CD (Terraform Plan & Apply)
├── infra
│   ├── main.tf         # Recurso do RDS e Security Groups
│   ├── provider.tf     # Configuração do Provider AWS e Backend S3
│   ├── variables.tf    # Declaração de variáveis
│   └── outputs.tf      # Outputs (Endpoint do banco)
└── README.md           # Documentação
```
### ⚙️ Pré-requisitos
Para executar este projeto, você precisará de:

- Terraform instalado (v1.5+).
- Conta na AWS (neste projeto, utilizamos o AWS Academy).
- Credenciais da AWS configuradas (AWS_ACCESS_KEY_ID, AWS_SECRET_ACCESS_KEY e AWS_SESSION_TOKEN).

### 💻 Como Executar Localmente
1. Configure as credenciais:<br>
Exporte suas credenciais do AWS Academy no terminal:
```
export AWS_ACCESS_KEY_ID="seu_access_key"
export AWS_SECRET_ACCESS_KEY="sua_secret_key"
export AWS_SESSION_TOKEN="seu_session_token"
```

2. Inicialize o Terraform:
```
terraform init
```
3. Verifique o plano de execução:
```
terraform plan
```
4. Aplique a infraestrutura:
```
terraform apply -auto-approve
```

### 🔄 Pipeline de CI/CD
O projeto conta com um workflow configurado no GitHub Actions que realiza o deploy automático seguindo as regras de proteção.

Pull Requests: Ao abrir um PR para a branch main, o pipeline executa o terraform fmt e terraform plan. Isso garante que o código esteja formatado e válido antes do merge.

Push na Main: Ao realizar o merge na main, o pipeline executa o terraform apply, aplicando as mudanças na AWS automaticamente.

### ⚠️ Notas sobre AWS Academy
Como este projeto utiliza o ambiente de laboratório AWS Academy, algumas adaptações foram necessárias:

- Região Fixa: O projeto está travado na região us-east-1 (N. Virginia), padrão do laboratório.
- VPC Padrão: Utilizamos a Default VPC para evitar erros de permissão na criação de novas redes virtuais.
- Skip Final Snapshot: A opção skip_final_snapshot = true foi ativada, pois o Academy frequentemente bloqueia a criação de snapshots finais ao destruir recursos.
- Backend S3: O estado do Terraform é salvo em um bucket S3 criado previamente, garantindo persistência entre as execuções do CI/CD.
