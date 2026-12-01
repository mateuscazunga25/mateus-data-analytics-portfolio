-- Project 01 — Consultas exploratórias SQL
-- Ajustar nomes de tabelas/colunas ao motor SQL utilizado.

-- 1. Verificar volume e período
SELECT
    COUNT(*) AS total_linhas,
    COUNT(DISTINCT Pedido_ID) AS pedidos_distintos,
    MIN(Data_Pedido) AS data_inicial,
    MAX(Data_Pedido) AS data_final
FROM FactVendas;

-- 2. Receita, custo e lucro por mês
SELECT
    DATE_TRUNC('month', Data_Pedido) AS mes,
    SUM(Quantidade * Preço_Unitário) AS receita_bruta,
    SUM(Quantidade * Custo_Unitário) AS custo_total,
    SUM((Quantidade * Preço_Unitário) - (Quantidade * Preço_Unitário * Percentagem_Desconto)
        - (Quantidade * Custo_Unitário)) AS lucro
FROM FactVendas
GROUP BY DATE_TRUNC('month', Data_Pedido)
ORDER BY mes;

-- 3. Desempenho por categoria
SELECT
    p.Categoria,
    SUM(v.Quantidade * v.Preço_Unitário) AS receita_bruta,
    SUM((v.Quantidade * v.Preço_Unitário) - (v.Quantidade * v.Preço_Unitário * v.Percentagem_Desconto)
        - (v.Quantidade * v.Custo_Unitário)) AS lucro
FROM FactVendas v
JOIN Produtos p ON p.Produto_ID = v.Produto_ID
GROUP BY p.Categoria
ORDER BY receita_bruta DESC;

-- 4. Desempenho por província
SELECT
    c.Provincia,
    COUNT(DISTINCT v.Pedido_ID) AS pedidos,
    SUM(v.Quantidade * v.Preço_Unitário) AS receita_bruta,
    SUM((v.Quantidade * v.Preço_Unitário) - (v.Quantidade * v.Preço_Unitário * v.Percentagem_Desconto)
        - (v.Quantidade * v.Custo_Unitário)) AS lucro
FROM FactVendas v
JOIN Clientes c ON c.Cliente_ID = v.Cliente_ID
GROUP BY c.Provincia
ORDER BY receita_bruta DESC;

-- 5. Produtos com margem negativa
SELECT
    v.Produto_ID,
    SUM((v.Quantidade * v.Preço_Unitário) - (v.Quantidade * v.Preço_Unitário * v.Percentagem_Desconto)
        - (v.Quantidade * v.Custo_Unitário)) AS lucro
FROM FactVendas v
GROUP BY v.Produto_ID
HAVING SUM((v.Quantidade * v.Preço_Unitário) - (v.Quantidade * v.Preço_Unitário * v.Percentagem_Desconto)
        - (v.Quantidade * v.Custo_Unitário)) < 0
ORDER BY lucro ASC;

-- 6. Ticket médio por canal
SELECT
    Canal_Venda,
    SUM(Quantidade * Preço_Unitário) / NULLIF(COUNT(DISTINCT Pedido_ID), 0) AS ticket_medio
FROM FactVendas
GROUP BY Canal_Venda
ORDER BY ticket_medio DESC;
