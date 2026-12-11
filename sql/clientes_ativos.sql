-- Clientes ativos na data de referência
SELECT count(DISTINCT p.id_cliente) AS clientes_ativos
FROM pedidos p
WHERE p.status = 'entregue'
  AND p.data_pedido >= DATE '2026-10-31' - INTERVAL '90 days'
  AND p.data_pedido <= DATE '2026-10-31';
