SELECT
    COUNT(*) AS total_registros,
    COUNT(DISTINCT produto_id) AS total_produtos,
    SUM(qtde_vendida) AS quantidade_vendida,
    ROUND(
        SUM(qtde_vendida * valor_unitario)::NUMERIC,
        2
    ) AS faturamento_total,
    COUNT(DISTINCT filial_id) AS total_filiais
FROM public.venda
WHERE data_emissao >= '2025-02-01'
  AND data_emissao < '2025-03-01';