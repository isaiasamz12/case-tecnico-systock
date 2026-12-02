CREATE TABLE public.produtos_filial (
    filial_id INTEGER NOT NULL,
    produto_id VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL,
    estoque DOUBLE PRECISION NOT NULL DEFAULT 0,
    preco_unitario DOUBLE PRECISION NOT NULL DEFAULT 0,
    preco_compra DOUBLE PRECISION NOT NULL DEFAULT 0,
    preco_venda DOUBLE PRECISION NOT NULL DEFAULT 0,
    idfornecedor BIGINT,
    CONSTRAINT produtos_filial_pkey
        PRIMARY KEY (filial_id, produto_id),
    CONSTRAINT produtos_filial_fornecedor_fkey
        FOREIGN KEY (idfornecedor)
        REFERENCES public.fornecedor (idfornecedor)
);