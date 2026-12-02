CREATE TABLE public.entradas_mercadoria (
    data_entrada DATE,
    nro_nfe VARCHAR(255) NOT NULL,
    item DOUBLE PRECISION NOT NULL DEFAULT 0,
    produto_id VARCHAR(25) NOT NULL DEFAULT '0',
    descricao_produto VARCHAR(255),
    ordem_compra INTEGER NOT NULL,
    qtde_recebida DOUBLE PRECISION,
    filial_id INTEGER,
    custo_unitario NUMERIC(12,4) NOT NULL DEFAULT 0
);