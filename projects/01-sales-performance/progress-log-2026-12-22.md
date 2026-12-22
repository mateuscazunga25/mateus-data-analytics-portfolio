# Registo de progresso — 22 de Dezembro de 2026

## Verificação do repositório

Foi consultado o conteúdo actual do repositório GitHub. Estão presentes:
- `README.md` e `index.html` na raiz;
- documentação geral e pastas dos seis projectos;
- plano de análise, preparação de dados, consultas SQL, medidas DAX e controlos de qualidade do Projecto 01.

Não foi encontrado no repositório o dataset bruto, a versão tratada, um ficheiro PBIX ou evidência de dashboard publicado. A limpeza real no Power Query continua por confirmar.

## Trabalho realizado nesta sessão

1. Criado `power-query-cleaning.m` com uma consulta-base M para:
   - ler a tabela Excel `Vendas_Brutas`;
   - limpar espaços e caracteres não imprimíveis em campos textuais;
   - normalizar valores conhecidos de canal, estado e método de pagamento;
   - converter datas e colunas numéricas quando presentes;
   - remover apenas linhas integralmente duplicadas;
   - preservar valores nulos para auditoria.

2. Actualizado `data-preparation.md` para corrigir um risco de modelação: não remover duplicados por `Pedido_ID` isoladamente, pois um pedido pode conter vários produtos. A chave de linha deve ser validada com a granularidade real; a consulta M remove apenas duplicados exactos nesta fase.

## Limitações e validação pendente

O script M é um ponto de partida, não uma limpeza executada. Pressupõe uma tabela Excel chamada `Vendas_Brutas` e nomes de colunas compatíveis. Deve ser aplicado ao ficheiro real e ajustado se os cabeçalhos forem diferentes. Os resultados precisam de validação no Power Query.

## Próxima acção prioritária

Executar `power-query-cleaning.m` no Excel/Power BI sobre o dataset original, verificar a pré-visualização e os tipos, comparar contagens antes/depois e auditar chaves duplicadas. Depois exportar a tabela tratada e publicar o dataset e o relatório de qualidade.