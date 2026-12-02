CREATE TABLE public.pedido_compra (
    pedido_id DOUBLE PRECISION NOT NULL DEFAULT 0,
    data_pedido DATE,
    item DOUBLE PRECISION NOT NULL DEFAULT 0,
    produto_id VARCHAR(25) NOT NULL DEFAULT '0',
    descricao_produto VARCHAR(255),
    ordem_compra DOUBLE PRECISION NOT NULL DEFAULT 0,
    qtde_pedida DOUBLE PRECISION,
    filial_id INTEGER,
    data_entrega DATE,
    qtde_entregue DOUBLE PRECISION NOT NULL DEFAULT 0,
    qtde_pendente DOUBLE PRECISION NOT NULL DEFAULT 0,
    preco_compra DOUBLE PRECISION DEFAULT 0,
    fornecedor_id INTEGER DEFAULT 0
);