# Modelagem e Implementação de Banco de Dados — Sistema de Supermercado

Projeto acadêmico de banco de dados relacional para gestão de um supermercado, desenvolvido durante o curso Técnico em Desenvolvimento de Sistemas (ETEC).

O projeto cobre todo o ciclo de modelagem de dados — do conceitual ao físico — incluindo criação do schema em MySQL, inserção de dados de exemplo e queries de consulta.

## Tecnologias

- MySQL
- Modelagem ER (conceitual, lógico e físico)

## Estrutura do projeto

```
├── script.sql              # Criação das tabelas, dados de exemplo e queries
└── docs/
    ├── modelo-conceitual.png
    └── modelo-logico.png
```

## Modelagem

### Modelo Conceitual

![Modelo Conceitual](docs/modelo-conceitual.png)

### Modelo Lógico

![Modelo Lógico](docs/modelo-logico.png)

## Entidades principais

- **Cliente** — dados pessoais, endereço, telefone, e-mail e pontos de fidelidade
- **Produto** — catálogo com preço, categoria e código de barras
- **Fornecedor** — dados de fornecedores e contato
- **Estoque** — controle de itens por fornecedor e produto
- **Colaboradores** — funcionários vinculados a uma unidade
- **Unidade Mercado** — unidades físicas do supermercado
- **Venda** e **Venda_Produto** — registro de vendas e itens vendidos (relação N:N entre venda e produto)
- **Forma_Pagamento** — formas de pagamento aceitas

## Destaques técnicos

- Normalização e uso de chaves estrangeiras para garantir integridade referencial
- Relação N:N entre vendas e produtos, resolvida com tabela associativa (`tbl_venda_produto`)
- Separação de endereço, telefone e e-mail em tabelas próprias, permitindo múltiplos registros por cliente
- Queries com `INNER JOIN` para relatórios de vendas por cliente e por produto

## Como rodar

1. Instale o MySQL (ou use um cliente como MySQL Workbench).
2. Execute o script:
   ```bash
   mysql -u seu_usuario -p < script.sql
   ```
3. O script cria o banco `db_supermercado`, as tabelas, os dados de exemplo e roda duas queries de demonstração.

## Autor

Lucas Santana — [LinkedIn](https://www.linkedin.com/in/lucas-santana-764885346)
