WITH pedidos AS (
    SELECT
        ordem_compra,
        SUM(qtde_pedida) AS quantidade_pedida,
        SUM(qtde_entregue) AS quantidade_entregue
    FROM public.pedido_compra
    GROUP BY ordem_compra
),
entradas AS (
    SELECT
        ordem_compra,
        SUM(qtde_recebida) AS quantidade_recebida
    FROM public.entradas_mercadoria
    GROUP BY ordem_compra
)
SELECT
    COALESCE(p.ordem_compra, e.ordem_compra) AS ordem_compra,
    p.quantidade_pedida,
    p.quantidade_entregue,
    e.quantidade_recebida,
    COALESCE(e.quantidade_recebida, 0)
      - COALESCE(p.quantidade_entregue, 0) AS diferenca
FROM pedidos p
FULL OUTER JOIN entradas e
    ON p.ordem_compra = e.ordem_compra
ORDER BY ordem_compra;