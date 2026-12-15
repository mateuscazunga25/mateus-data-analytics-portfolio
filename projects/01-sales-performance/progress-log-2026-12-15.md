# Weekly Progress Log — Project 01

**Data de revisão:** 15 de Dezembro de 2026

## Estado verificado no repositório

### Confirmado
- Repositório GitHub acessível.
- Website inicial presente em `index.html`.
- Estrutura de pastas `assets/`, `documentation/` e `projects/` presente.
- Projecto 01 documentado com:
  - `README.md`
  - `analysis-plan.md`
  - `data-preparation.md`
  - `exploratory-queries.sql`
  - `measures.dax`
  - `quality-checks.md`

### Ainda não confirmado no repositório
- Dataset bruto em formato Excel/CSV.
- Dataset limpo/tratado.
- Evidência executada da limpeza no Power Query.
- Resultados da análise exploratória.
- Ficheiro Power BI (`.pbix`) ou imagens do dashboard.
- Insights e recomendações baseados em resultados calculados.

## Resultado desta revisão

Foi feita uma verificação da estrutura actual do repositório e dos ficheiros já publicados. A documentação técnica está organizada, mas ainda não há dados publicados que permitam validar os KPIs ou produzir conclusões de negócio.

## Próximo bloqueio prioritário

Publicar o dataset do Projecto 01 em duas versões claramente identificadas:

1. `data/raw/` — fonte original, sem alterações;
2. `data/processed/` — versão tratada após Power Query.

Depois da publicação, devem ser acrescentados:
- um relatório de contagem de linhas e colunas;
- validação de duplicados, nulos e chaves;
- reconciliação entre receita bruta, descontos, receita líquida, custos e lucro.

## Critério para avançar

O modelo Power BI e as medidas DAX só devem ser considerados validados depois de existir uma versão tratada do dataset e evidência dos controlos de qualidade.
