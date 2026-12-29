// Project 01 — TechDistrib Angola
// Fonte: tabela Excel Vendas_Brutas, com os nomes de coluna do dataset fornecido.
// Granularidade: uma linha de produto dentro de um pedido.
let
    Fonte = Excel.CurrentWorkbook(){[Name="Vendas_Brutas"]}[Content],

    // Limpa espaços e caracteres não imprimíveis em todas as colunas de texto.
    ColunasTexto = Table.ColumnsOfType(Fonte, {type text}),
    TextoLimpo = Table.TransformColumns(
        Fonte,
        List.Transform(ColunasTexto, (c) => {c, each if _ is text then Text.Trim(Text.Clean(_)) else _, type text})
    ),

    // Normaliza variantes conhecidas sem alterar valores desconhecidos.
    CanalNormalizado = Table.TransformColumns(TextoLimpo, {{"Canal_Venda", each
        if _ = null then null else
        let v = Text.Lower(_) in
            if v = "online" then "Online"
            else if v = "loja" then "Loja"
            else if v = "venda corporativa" then "Venda Corporativa"
            else _, type text}}),

    EstadoNormalizado = Table.TransformColumns(CanalNormalizado, {{"Estado_Pedido", each
        if _ = null then null else
        let v = Text.Lower(_) in
            if v = "concluída" or v = "concluida" then "Concluída"
            else if v = "pendente" then "Pendente"
            else if v = "cancelada" then "Cancelada"
            else _, type text}}),

    Tipos = Table.TransformColumnTypes(EstadoNormalizado, {
        {"Pedido_ID", type text}, {"Data_Pedido", type date},
        {"Cliente_ID", type text}, {"Produto_ID", type text}, {"Vendedor_ID", type text},
        {"Provincia_Entrega", type text}, {"Canal_Venda", type text},
        {"Quantidade", Int64.Type}, {"Preco_Unitario_Kz", Currency.Type},
        {"Custo_Unitario_Kz", Currency.Type}, {"Desconto_pct", Percentage.Type},
        {"Metodo_Pagamento", type text}, {"Estado_Pedido", type text}
    }, "pt-PT"),

    // Remove somente duplicados integrais. Não deduplicar por Pedido_ID isoladamente.
    SemDuplicadosExactos = Table.Distinct(Tipos),

    ComValorBruto = Table.AddColumn(SemDuplicadosExactos, "Valor_Bruto_Kz", each [Quantidade] * [Preco_Unitario_Kz], Currency.Type),
    ComDesconto = Table.AddColumn(ComValorBruto, "Valor_Desconto_Kz", each [Valor_Bruto_Kz] * [Desconto_pct], Currency.Type),
    ComReceitaLiquida = Table.AddColumn(ComDesconto, "Receita_Liquida_Kz", each [Valor_Bruto_Kz] - [Valor_Desconto_Kz], Currency.Type),
    ComCustoTotal = Table.AddColumn(ComReceitaLiquida, "Custo_Total_Kz", each [Quantidade] * [Custo_Unitario_Kz], Currency.Type),
    ComLucro = Table.AddColumn(ComCustoTotal, "Lucro_Kz", each [Receita_Liquida_Kz] - [Custo_Total_Kz], Currency.Type),
    ComMargem = Table.AddColumn(ComLucro, "Margem_Lucro_pct", each if [Receita_Liquida_Kz] = 0 then null else [Lucro_Kz] / [Receita_Liquida_Kz], Percentage.Type)
in
    ComMargem
