CREATE TABLE public.fornecedor (
    idfornecedor BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    codigo_origem VARCHAR(25) NOT NULL UNIQUE,
    razao_social VARCHAR(255) NOT NULL
);