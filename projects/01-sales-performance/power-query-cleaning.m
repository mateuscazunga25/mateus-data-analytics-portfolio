// Project 01 — TechDistrib Angola
// Consulta-base Power Query (M) para a tabela Excel "Vendas_Brutas".
// Pressuposto: o ficheiro de origem está aberto no Excel e a tabela chama-se Vendas_Brutas.
// Revê os tipos e os nomes das colunas depois de ligares o ficheiro real.

let
    Fonte = Excel.CurrentWorkbook(){[Name="Vendas_Brutas"]}[Content],

    // Limpeza de texto sem alterar valores nulos.
    ColunasTexto = List.Intersect({
        Table.ColumnNames(Fonte),
        {"Pedido_ID", "Produto_ID", "Cliente_ID", "Vendedor_ID",
         "Canal_Venda", "Estado_Pedido", "Método_Pagamento",
         "Provincia", "Província", "Municipio", "Município"}
    }),
    TextoLimpo = Table.TransformColumns(
        Fonte,
        List.Transform(
            ColunasTexto,
            (nome) => {nome, each if _ is text then Text.Trim(Text.Clean(_)) else _, type any}
        )
    ),

    // Normalização de categorias conhecidas; valores não mapeados são preservados.
    NormalizarCanal = (valor as any) as any =>
        if valor is text then
            let v = Text.Lower(Text.Trim(valor))
            in
                if List.Contains({"loja", "presencial", "loja física", "loja fisica"}, v) then "Loja"
                else if List.Contains({"online", "e-commerce", "ecommerce", "internet"}, v) then "Online"
                else if List.Contains({"telefone", "chamada", "call center"}, v) then "Telefone"
                else Text.Proper(v)
        else valor,

    NormalizarEstado = (valor as any) as any =>
        if valor is text then
            let v = Text.Lower(Text.Trim(valor))
            in
                if List.Contains({"entregue", "concluído", "concluido", "completed"}, v) then "Entregue"
                else if List.Contains({"pendente", "em espera", "processing"}, v) then "Pendente"
                else if List.Contains({"cancelado", "cancelada", "cancelled"}, v) then "Cancelado"
                else Text.Proper(v)
        else valor,

    NormalizarPagamento = (valor as any) as any =>
        if valor is text then
            let v = Text.Lower(Text.Trim(valor))
            in
                if List.Contains({"transferência", "transferencia", "transfer"}, v) then "Transferência"
                else if List.Contains({"dinheiro", "cash"}, v) then "Dinheiro"
                else if List.Contains({"cartão", "cartao", "card"}, v) then "Cartão"
                else Text.Proper(v)
        else valor,

    AplicarCanal =
        if List.Contains(Table.ColumnNames(TextoLimpo), "Canal_Venda")
        then Table.TransformColumns(TextoLimpo, {{"Canal_Venda", NormalizarCanal, type text}})
        else TextoLimpo,

    AplicarEstado =
        if List.Contains(Table.ColumnNames(AplicarCanal), "Estado_Pedido")
        then Table.TransformColumns(AplicarCanal, {{"Estado_Pedido", NormalizarEstado, type text}})
        else AplicarCanal,

    AplicarPagamento =
        if List.Contains(Table.ColumnNames(AplicarEstado), "Método_Pagamento")
        then Table.TransformColumns(AplicarEstado, {{"Método_Pagamento", NormalizarPagamento, type text}})
        else AplicarEstado,

    // Converter datas e números apenas quando as colunas existirem.
    ColunasData = List.Intersect({Table.ColumnNames(AplicarPagamento), {"Data"}}),
    DatasConvertidas = Table.TransformColumnTypes(
        AplicarPagamento,
        List.Transform(ColunasData, each {_, type date}),
        "pt-PT"
    ),
    TiposNumericos = List.Intersect({
        Table.ColumnNames(DatasConvertidas),
        {"Quantidade", "Desconto", "Percentagem_Desconto", "Preço_Unitário", "Custo_Unitário"}
    }),
    NumerosConvertidos = Table.TransformColumnTypes(
        DatasConvertidas,
        List.Transform(TiposNumericos, each {_, type number}),
        "pt-PT"
    ),

    // Remove apenas linhas integralmente iguais.
    // NÃO remover por Pedido_ID isoladamente: um pedido pode conter vários produtos/linhas.
    DuplicadosExactosRemovidos = Table.Distinct(NumerosConvertidos),

    // Mantém nulos para análise; não inventa províncias, pagamentos ou outros valores.
    Resultado = DuplicadosExactosRemovidos
in
    Resultado
