-- Ticket médio por mês: faturamento líquido / pedidos entregues
WITH mensal AS (
  SELECT to_char(p.data_pedido, 'YYYY-MM') AS mes,
         sum(i.qtd * i.preco_unit * (1 - coalesce(i.desconto, 0))) AS faturamento,
         count(DISTINCT p.id_pedido) AS qtd_pedidos
  FROM pedidos p
  JOIN itens_pedido i ON i.id_pedido = p.id_pedido
  WHERE p.status = 'entregue'
  GROUP BY 1
)
SELECT mes, round(faturamento / qtd_pedidos, 2) AS ticket_medio
FROM mensal
ORDER BY mes;
