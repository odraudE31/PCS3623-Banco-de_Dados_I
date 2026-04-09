# Parte 2 - Modelagem do Banco de Dados

Este diretorio contem os arquivos da **Parte 2** do trabalho (modelagem):

- `modelagem_parte2.sql`: script SQL com criacao das tabelas e carga inicial de dados.
- `der_parte2.mmd`: diagrama entidade-relacionamento em Mermaid.
- `modelagem_secao_b.md`: descricao textual da modelagem conceitual e relacional.
- `parte_b_visual.md`: visao visual (Mermaid + tabelas resultantes).

## Requisitos atendidos

- Minimo de 4 entidades no DER: atendido (4 entidades).
- Tabelas resultantes do diagrama: atendido.
- Minimo de 10 registros por tabela: atendido no script.

## Como executar o SQL (PostgreSQL)

```bash
psql -U seu_usuario -d seu_banco -f parte2/modelagem_parte2.sql
```

## Como visualizar o DER

Opcoes:

1. Abrir o arquivo `der_parte2.mmd` em uma extensao Mermaid no VS Code.
2. Colar o conteudo no Mermaid Live Editor.
