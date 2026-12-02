SELECT
    COUNT(*) AS total_produtos,
    COUNT(idfornecedor) AS produtos_com_fornecedor,
    COUNT(*) FILTER (
        WHERE idfornecedor IS NULL
    ) AS produtos_sem_fornecedor
FROM public.produtos_filial;