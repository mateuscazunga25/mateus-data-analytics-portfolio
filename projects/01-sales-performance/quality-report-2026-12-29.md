# TechDistrib Angola — preparação e qualidade dos dados

## Fonte e escopo
- Ficheiro de origem: `TechDistrib_Angola_Dataset_Inicial.xlsx`.
- Folha analisada: `Vendas_Brutas`.
- Granularidade observada: uma linha por produto incluído num pedido.
- Período: 04/01/2025 a 29/10/2026.
- Dados sintéticos, exclusivamente para demonstração.

## Transformações aplicadas
1. Remoção de espaços e caracteres não imprimíveis nos campos de texto.
2. Normalização de `Canal_Venda` e `Estado_Pedido`.
3. Conversão de `Data_Pedido` e campos numéricos.
4. Remoção de uma linha integralmente duplicada; não foi usada a chave `Pedido_ID` isoladamente.
5. Preservação dos valores em falta de província e método de pagamento.
6. Criação de valor bruto, desconto, receita líquida, custo total, lucro e margem.
7. Validação das chaves de produto, cliente e vendedor após a remoção de espaços.

## Controlos de qualidade

| Verificação | Resultado |
|---|---:|
| Linhas de origem | 651 |
| Duplicados integrais removidos | 1 |
| Linhas tratadas | 650 |
| IDs de pedido repetidos após limpeza | 0 |
| Produto sem correspondência | 0 |
| Cliente sem correspondência | 0 |
| Vendedor sem correspondência | 0 |
| Datas inválidas/nulas após conversão | 0 |
| Província em falta | 1 |
| Método de pagamento em falta | 1 |

## KPIs preliminares — apenas pedidos Concluída

| Indicador | Resultado |
|---|---:|
| Linhas concluídas | 520 |
| Pedidos concluídos distintos | 520 |
| Receita bruta | 281 337 680 Kz |
| Descontos | 9 759 361 Kz |
| Receita líquida | 271 578 319 Kz |
| Custo total | 204 620 000 Kz |
| Lucro | 66 958 319 Kz |
| Margem sobre receita líquida | 24,66% |
| Ticket médio por pedido | 522 266 Kz |

## Limitações e decisões
- Os dois campos em falta foram preservados; não se deve inventar província ou método de pagamento.
- Os estados Pendente e Cancelada foram mantidos, mas excluídos dos KPIs de vendas concluídas.
- Após remover a linha exactamente duplicada, não há repetição de `Pedido_ID` nesta fonte. A granularidade continua a ser linha de produto/pedido; não generalizar a regra a outras fontes.
- Os KPIs são resultados preliminares do dataset sintético e devem ser reconciliados no Power BI antes de serem apresentados como conclusões finais.
