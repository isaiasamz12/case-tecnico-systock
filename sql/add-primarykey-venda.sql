ALTER TABLE public.venda
ADD PRIMARY KEY (
    filial_id,
    venda_id,
    data_emissao,
    produto_id,
    item,
    horariomov
);