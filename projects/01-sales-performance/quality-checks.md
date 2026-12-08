# Project 01 — Controlo de qualidade e estado de execução

## Estado verificado em 08 de Dezembro de 2026

| Entregável | Estado | Evidência disponível |
|---|---|---|
| Estrutura do repositório | Concluído | Pastas e ficheiros de documentação existentes no GitHub |
| Website inicial | Concluído em versão inicial | `index.html` existente na raiz do repositório |
| Dataset bruto publicado | Não confirmado | Não existe evidência consultada nesta revisão |
| Dataset limpo publicado | Não confirmado | Não existe evidência consultada nesta revisão |
| Limpeza no Power Query executada | Não confirmado | Apenas regras documentadas |
| Consultas exploratórias executadas | Não confirmado | Apenas ficheiro SQL preparado |
| Modelo Power BI | Não confirmado | Medidas DAX preparadas, sem ficheiro/modelo publicado |
| Dashboard Power BI | Não confirmado | Sem ficheiro ou imagem publicada |
| Insights e recomendações | Pendente | Dependem da execução e validação dos dados |

## Próximo bloqueio

O bloqueio principal é a ausência do dataset bruto e da versão tratada no repositório. Sem esses ficheiros não é possível validar:

- o número real de linhas e pedidos;
- duplicados e valores nulos;
- período coberto;
- consistência das chaves;
- resultados das medidas DAX;
- conclusões do dashboard.

## Checklist de publicação de dados

Quando os ficheiros estiverem disponíveis, publicar com nomes explícitos:

- `data/raw/TechDistrib_Angola_Vendas_Brutas.csv`
- `data/raw/TechDistrib_Angola_Dimensoes.xlsx`
- `data/processed/TechDistrib_Angola_Vendas_Clean.csv`
- `data/processed/data-quality-report.md`

## Critérios mínimos de validação

1. `Pedido_ID` sem duplicados indevidos.
2. Datas válidas e dentro do período esperado.
3. Quantidade, preço e custo sem valores negativos não justificados.
4. Chaves de produto, cliente e vendedor com correspondência nas dimensões.
5. Descontos dentro do intervalo acordado.
6. Registos com campos nulos documentados.
7. Reconciliação entre receita, desconto, custo e lucro.
8. Contagem final de linhas registada no relatório.

## Próxima acção recomendada

Executar a limpeza no Power Query e anexar ao repositório a versão bruta, a versão tratada e o relatório de controlos. Só depois actualizar o estado do projecto para indicar que a preparação foi validada.
