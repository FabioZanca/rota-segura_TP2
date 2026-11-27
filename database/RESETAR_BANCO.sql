-- ROTA SEGURA: LIMPEZA TOTAL DOS DADOS
-- ATENCAO: apaga permanentemente todos os clientes, veiculos e contratos
-- do banco rota_segura. Execute somente se realmente deseja iniciar do zero.

USE rota_segura;

START TRANSACTION;

-- Primeiro os contratos, pois possuem chaves estrangeiras para clientes e veiculos.
DELETE FROM contratos;
DELETE FROM clientes;
DELETE FROM veiculos;

COMMIT;

-- Conferencia: os tres totais devem retornar 0.
SELECT 'clientes' AS tabela, COUNT(*) AS total FROM clientes
UNION ALL
SELECT 'veiculos', COUNT(*) FROM veiculos
UNION ALL
SELECT 'contratos', COUNT(*) FROM contratos;

-- Conferencia: todos os veiculos devem estar ausentes; consulta sem resultados.
SELECT placa, status FROM veiculos;
