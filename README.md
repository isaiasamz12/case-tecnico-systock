# Case Técnico --- Integração de Dados

Banco de dados: **PostgreSQL**\
Banco: `systock_teste`\
Ferramenta: DBeaver Community

## Estrutura do projeto

case-tecnico-systock/
├── backup/
│   └── systock_teste_backup.backup
├── sql/
│   └── Scripts SQL referentes ao schema public
├── documentacao/
│   └── documentacao_tecnica_case_systock.docx
└── README.md

## Schema staging

O schema `staging` foi utilizado para importar e preservar os dados
originais das cinco abas da planilha: `venda`, `pedido_compra`,
`entradas_mercadoria`, `produtos_filial` e `fornecedor`.

Foram importados **122 registros** no total. O staging foi utilizado
como origem para a carga das tabelas definitivas.

## Schema public

O schema `public` concentra as tabelas definitivas do projeto:

  Tabela                    Registros carregados
  ----------------------- ----------------------
  `fornecedor`                                20
  `produtos_filial`                           20
  `pedido_compra`                             29
  `entradas_mercadoria`                       20
  `venda`                                     33
  **Total**                              **122**

Foram criadas as estruturas e chaves primárias das tabelas, realizados
os relacionamentos necessários e transferidos os dados do `staging` para
o `public`.

Também foram desenvolvidas as consultas solicitadas no case, as
transformações de dados e a função e trigger para relacionar o código
original do fornecedor ao identificador numérico em `produtos_filial`.

## Scripts SQL

A pasta `sql/` contém os scripts SQL utilizados exclusivamente na
construção e validação do schema `public`, incluindo criação das
tabelas, chaves e relacionamentos, carga dos dados, consultas, função,
trigger e validações.

## Backup

O backup do banco `systock_teste` foi gerado pelo DBeaver em formato
Custom.

Arquivo: `backup/systock_teste_backup.backup`\
Tamanho informado: 25 KB.

## Documentação

A pasta `documentacao/` contém a documentação técnica do processo, com
os problemas identificados, tratamentos aplicados, consultas realizadas
e resultados das validações.
