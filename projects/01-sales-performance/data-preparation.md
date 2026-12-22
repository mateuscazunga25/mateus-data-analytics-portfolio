# Project 01 — Preparação de dados

## Objectivo

Definir uma preparação reproduzível para transformar a tabela bruta de vendas num modelo pronto para análise no Power BI.

## Fontes previstas

- `Vendas_Brutas`: tabela de factos com os pedidos.
- `Produtos`: catálogo de produtos e categorias.
- `Clientes`: informação de clientes e localização.
- `Vendedores`: equipa comercial.

## Chave e granularidade

- **Granularidade:** uma linha representa um produto vendido num pedido.
- **Chave do pedido:** `Pedido_ID`.
- **Chave recomendada da linha:** combinação de `Pedido_ID` + `Produto_ID` quando existir mais de uma linha por pedido.
- **Relacionamentos:** Vendas → Produtos, Vendas → Clientes e Vendas → Vendedores através das respectivas chaves.

## Regras de limpeza no Power Query

1. Promover a primeira linha a cabeçalhos.
2. Aplicar `Trim` e `Clean` aos campos de texto.
3. Normalizar categorias, canais e estados para uma grafia única.
4. Remover apenas linhas integralmente duplicadas na primeira passagem. Não eliminar por `Pedido_ID` isoladamente: um pedido pode conter vários produtos. Auditar a combinação `Pedido_ID` + `Produto_ID` antes de decidir se representa uma chave única.
5. Converter datas para o tipo `date`.
6. Converter quantidade, preço, desconto e custo para tipos numéricos.
7. Preservar nulos de origem; não preencher valores sem regra de negócio documentada.
8. Validar valores negativos ou zero em quantidade, preço e custo.
9. Criar colunas calculadas:
   - `Valor_Bruto = Quantidade × Preço_Unitário`
   - `Valor_Desconto = Valor_Bruto × Percentagem_Desconto`
   - `Receita_Líquida = Valor_Bruto − Valor_Desconto`
   - `Custo_Total = Quantidade × Custo_Unitário`
   - `Lucro = Receita_Líquida − Custo_Total`
10. Carregar a tabela final com nome `FactVendas`.

## Controlos de qualidade antes do Power BI

- Número de linhas antes e depois da limpeza.
- Número de pedidos distintos.
- Número de duplicados removidos.
- Quantidade de valores nulos por coluna.
- Soma da receita líquida comparada com a fonte.
- Registos com margem negativa.
- Datas fora do período esperado.
- Chaves sem correspondência nas tabelas dimensão.

## Evidência a anexar posteriormente

- Ficheiro M da consulta Power Query (`power-query-cleaning.m`) e capturas da execução.
- Exportação da tabela tratada.
- Registo dos controlos de qualidade.
- Versão do modelo Power BI com as relações validadas.

> Estado actual: existe um modelo M inicial em `power-query-cleaning.m`, ainda por executar e validar contra o ficheiro Excel real. A limpeza dos dados ainda não está confirmada.
