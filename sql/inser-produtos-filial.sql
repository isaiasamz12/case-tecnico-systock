INSERT INTO public.produtos_filial (
    filial_id,
    produto_id,
    descricao,
    estoque,
    preco_unitario,
    preco_compra,
    preco_venda,
    idfornecedor
)
SELECT
    pf.filial_id,
    pf.idproduto,
    pf.descricao,
    pf.estoque,
    pf.preco_unitario,
    pf.preco_compra,
    pf.preco_venda,
    f.idfornecedor
FROM staging.produtos_filial_import pf
LEFT JOIN public.fornecedor f
    ON f.codigo_origem = pf.idfornecedor;