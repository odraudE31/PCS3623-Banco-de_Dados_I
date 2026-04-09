# Parte B - Modelagem Visual do Banco de Dados

## Diagrama Entidade-Relacionamento

```mermaid
erDiagram
    ADMINISTRADORA ||--o{ FUNDO : administra
    FUNDO ||--o{ COTA_HISTORICO : possui
    COTISTA ||--o{ PARTICIPACAO : realiza
    FUNDO ||--o{ PARTICIPACAO : recebe

    ADMINISTRADORA {
        int id_administradora PK
        string nome
        string cnpj
        string pais
        date data_fundacao
    }

    COTISTA {
        int id_cotista PK
        string nome
        string cpf
        string email
        string perfil_risco
        date data_cadastro
    }

    FUNDO {
        int id_fundo PK
        string nome
        string cnpj
        string classe
        decimal taxa_adm
        decimal patrimonio_liquido
        int id_administradora FK
    }

    COTA_HISTORICO {
        int id_cota_historico PK
        int id_fundo FK
        date data_referencia
        decimal valor_cota
    }

    PARTICIPACAO {
        int id_participacao PK
        int id_cotista FK
        int id_fundo FK
        date data_entrada
        decimal qtd_cotas
        decimal valor_medio
    }
```

## Tabelas Resultantes

### Administradora

| Campo | Tipo | Chave | Restricao |
|---|---|---|---|
| id_administradora | INT | PK | Identidade |
| nome | VARCHAR(120) |  | Nao nulo |
| cnpj | CHAR(14) | UK | Nao nulo |
| pais | VARCHAR(60) |  | Nao nulo |
| data_fundacao | DATE |  | Nao nulo |

### Cotista

| Campo | Tipo | Chave | Restricao |
|---|---|---|---|
| id_cotista | INT | PK | Identidade |
| nome | VARCHAR(120) |  | Nao nulo |
| cpf | CHAR(11) | UK | Nao nulo |
| email | VARCHAR(160) | UK | Nao nulo |
| perfil_risco | VARCHAR(20) |  | Valores permitidos |
| data_cadastro | DATE |  | Nao nulo |

### Fundo

| Campo | Tipo | Chave | Restricao |
|---|---|---|---|
| id_fundo | INT | PK | Identidade |
| nome | VARCHAR(140) |  | Nao nulo |
| cnpj | CHAR(14) | UK | Nao nulo |
| classe | VARCHAR(40) |  | Nao nulo |
| taxa_adm | NUMERIC(5,2) |  | Entre 0 e 20 |
| patrimonio_liquido | NUMERIC(16,2) |  | Maior ou igual a zero |
| id_administradora | INT | FK | Referencia administradora |

### Cota_Historico

| Campo | Tipo | Chave | Restricao |
|---|---|---|---|
| id_cota_historico | INT | PK | Identidade |
| id_fundo | INT | FK | Referencia fundo |
| data_referencia | DATE |  | Nao nulo |
| valor_cota | NUMERIC(12,4) |  | Maior que zero |

### Participacao

| Campo | Tipo | Chave | Restricao |
|---|---|---|---|
| id_participacao | INT | PK | Identidade |
| id_cotista | INT | FK | Referencia cotista |
| id_fundo | INT | FK | Referencia fundo |
| data_entrada | DATE |  | Nao nulo |
| qtd_cotas | NUMERIC(16,4) |  | Maior que zero |
| valor_medio | NUMERIC(12,4) |  | Maior que zero |

## Cargas de Dados

O script SQL da modelagem contem 10 registros inseridos para cada tabela, atendendo ao requisito minimo do trabalho.

Arquivos de apoio:

- [modelagem_parte2.sql](modelagem_parte2.sql)
- [der_parte2.mmd](der_parte2.mmd)
