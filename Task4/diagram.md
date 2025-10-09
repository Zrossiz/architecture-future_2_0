```mermaid
graph TD

subgraph "Cloud Provider (AWS)"
    VPC["VPC (10.10.0.0/16)"]
    IGW["Internet Gateway"]
    NAT["NAT Gateway"]
    S3["S3 Bucket: Data Lake"]

    subgraph "Public Subnets"
        Bastion["EC2 Bastion Host"]
    end

    subgraph "Private Subnets"
        AIApp["AI EC2 Instances - Python"]
        FintechApp["Fintech EC2 Instances - Golang/Java"]
        RDS["RDS SQL Server Database"]
    end

    VPC --> IGW
    VPC --> NAT
    VPC --> Bastion
    VPC --> AIApp
    VPC --> FintechApp
    VPC --> RDS
    S3 -.-> AIApp
    S3 -.-> FintechApp
    Bastion --> AIApp
    Bastion --> RDS
    AIApp --> RDS
    FintechApp --> RDS
end

subgraph "Terraform Management"
    TF["Terraform Configuration (.tf files)"]
    TF -->|Создаёт| VPC
    TF -->|Создаёт| IGW
    TF -->|Создаёт| NAT
    TF -->|Создаёт| Subnets
    TF -->|Создаёт| SecurityGroups
    TF -->|Создаёт| Bastion
    TF -->|Создаёт| EC2_AI
    TF -->|Создаёт| EC2_Fintech
    TF -->|Создаёт| RDS
    TF -->|Создаёт| S3
end

subgraph "Manual / External Actions"
    Admin["Администратор / DevOps"]
    Admin -->|Загружает SSH ключ| Bastion
    Admin -->|Настраивает приложения| AIApp
    Admin -->|Разворачивает BI/Portal| FintechApp
end
