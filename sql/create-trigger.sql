CREATE TRIGGER trg_atualiza_idfornecedor
BEFORE INSERT OR UPDATE OF codigo_fornecedor_origem
ON public.produtos_filial
FOR EACH ROW
EXECUTE FUNCTION public.fn_atualiza_idfornecedor();