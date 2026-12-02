CREATE OR REPLACE FUNCTION public.fn_atualiza_idfornecedor()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.codigo_fornecedor_origem IS NULL
       OR TRIM(NEW.codigo_fornecedor_origem) = '' THEN
        NEW.idfornecedor := NULL;
        RETURN NEW;
    END IF;

    SELECT idfornecedor
    INTO NEW.idfornecedor
    FROM public.fornecedor
    WHERE codigo_origem = NEW.codigo_fornecedor_origem;

    IF NEW.idfornecedor IS NULL THEN
        RAISE EXCEPTION 'Fornecedor não encontrado: %',
            NEW.codigo_fornecedor_origem;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;