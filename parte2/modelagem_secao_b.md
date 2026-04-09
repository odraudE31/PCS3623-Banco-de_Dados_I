# Modelagem do Banco de Dados (B)

## 1. Objetivo da modelagem

Esta etapa apresenta a modelagem do Banco de Dados para o Sistema de Gestao de Cotistas de Fundos de Investimento. O objetivo e estruturar o armazenamento de informacoes sobre cotistas, fundos, administradores e as participacoes de cada cotista em cada fundo.

## 2. Entidades do sistema

O modelo foi construido com 4 entidades, atendendo ao requisito minimo de 4 conjuntos de entidades.

### 2.1 Administradora
Representa a empresa responsavel pela administracao de um ou mais fundos.

Atributos principais:
- id_administradora
- nome
- cnpj
- pais
- data_fundacao

### 2.2 Cotista
Representa o investidor cadastrado no sistema.

Atributos principais:
- id_cotista
- nome
- cpf
- email
- perfil_risco
- data_cadastro

### 2.3 Fundo
Representa o fundo de investimento disponivel para aplicacao.

Atributos principais:
- id_fundo
- nome
- cnpj
- classe
- taxa_adm
- patrimonio_liquido
- id_administradora

### 2.4 Participacao
Representa a aplicacao feita por um cotista em um fundo.

Atributos principais:
- id_participacao
- id_cotista
- id_fundo
- data_entrada
- qtd_cotas
- valor_medio

## 3. Relacionamentos

O modelo adota os seguintes relacionamentos:

- Uma administradora pode administrar varios fundos.
- Um fundo pertence a uma unica administradora.
- Um cotista pode participar de varios fundos.
- Um fundo pode receber participacoes de varios cotistas.
- Cada participacao esta associada a um unico cotista e a um unico fundo.

## 4. Regras de negocio

As principais regras aplicadas no modelo sao:

- Um cotista pode investir em varios fundos.
- Um fundo pode possuir varios cotistas.
- Cada participacao esta associada a um unico cotista e a um unico fundo.
- O valor da aplicacao deve ser positivo.
- O cotista pode realizar aplicacoes em diferentes fundos ao longo do tempo.
- Administradores sao responsaveis pelo cadastro e atualizacao dos fundos.

## 5. Estrutura relacional implementada

O diagrama foi transformado nas seguintes tabelas:

- administradora
- cotista
- fundo
- participacao

Cada tabela possui pelo menos 10 registros de exemplo inseridos no script SQL, atendendo ao requisito do trabalho.

## 6. Arquivos gerados

- Script SQL com criacao das tabelas e carga de dados: [modelagem_parte2.sql](modelagem_parte2.sql)
- Diagrama entidade-relacionamento em Mermaid: [der_parte2.mmd](der_parte2.mmd)
- Documentacao textual da secao B: [modelagem_secao_b.md](modelagem_secao_b.md)
- Documentacao visual da secao B: [parte_b_visual.md](parte_b_visual.md)

## 7. Observacao sobre a entidade Aplicacao

No enunciado, a entidade central de investimento aparece como "Aplicacao". Neste modelo, ela foi representada pela tabela "participacao", pois ela registra a ligacao entre cotista e fundo, juntamente com a quantidade de cotas e o valor medio investido.